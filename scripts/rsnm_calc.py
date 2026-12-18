"""Read SNM from the half-cell VTC data written by ngspice (wrdata rsnm_vtc.txt).

wrdata writes 4 columns for `wrdata file v(qa) v(qb)`: vin, v(qa), vin, v(qb).

Butterfly in the (x = QB, y = Q) plane:
  curve A (half A): x = vin,   y = v(qa)    i.e. Q  = f1(QB)
  curve B (half B): x = v(qb), y = vin      i.e. QB = f2(Q)

Largest-square method (45-degree rotation): along each line x - y = c, the
square diagonal is the gap between the two curves in s = x + y, so the
square side is (gap in s) / 2. Take the maximum in each eye; RSNM is the
smaller eye.
"""
import sys
import numpy as np

fname = sys.argv[1] if len(sys.argv) > 1 else "rsnm_vtc.txt"
d = np.loadtxt(fname)
vin, qa, qb = d[:, 0], d[:, 1], d[:, 3]

xa, ya = vin, qa
xb, yb = qb, vin


def by_c(x, y):
    c = x - y
    s = x + y
    i = np.argsort(c)
    return c[i], s[i]


ca, sa = by_c(xa, ya)
cb, sb = by_c(xb, yb)

lo = max(ca.min(), cb.min())
hi = min(ca.max(), cb.max())
c = np.linspace(lo, hi, 20001)
gap = np.interp(c, cb, sb) - np.interp(c, ca, sa)

i1 = gap.argmax()
i2 = (-gap).argmax()
eye1 = gap[i1] / 2
eye2 = -gap[i2] / 2
rsnm = min(eye1, eye2)


def square(i):
    """Lower-left corner (x0, y0) and side of the largest square at c[i].

    The two curve points on the line x - y = c[i] are opposite corners of
    the square, so the corner with the smaller s = x + y is the lower-left one.
    """
    ci = c[i]
    s_a = np.interp(ci, ca, sa)
    s_b = np.interp(ci, cb, sb)
    s_lo = min(s_a, s_b)
    return (s_lo + ci) / 2, (s_lo - ci) / 2, abs(s_b - s_a) / 2

print(f"eye 1 square side : {eye1 * 1000:8.3f} mV")
print(f"eye 2 square side : {eye2 * 1000:8.3f} mV")
print(f"RSNM (smaller eye): {rsnm * 1000:8.3f} mV")
print(f"output low level  : v(qa) at vin=VDD = {qa[-1] * 1000:.1f} mV")

try:
    import matplotlib.pyplot as plt

    plt.figure(figsize=(5, 5))
    plt.plot(xa, ya, label="Q = f1(QB)")
    plt.plot(xb, yb, label="QB = f2(Q)")
    plt.xlabel("QB (V)")
    plt.ylabel("Q (V)")
    from matplotlib.patches import Rectangle

    for i in (i1, i2):
        x0, y0, side = square(i)
        plt.gca().add_patch(
            Rectangle((x0, y0), side, side, fill=False, edgecolor="red", linewidth=1.5)
        )
        plt.text(
            x0 + side / 2,
            y0 + side / 2,
            f"{side * 1000:.0f} mV",
            ha="center",
            va="center",
            color="red",
        )
    plt.title(f"Read butterfly, RSNM = {rsnm * 1000:.1f} mV")
    plt.gca().set_aspect("equal")
    plt.grid(True)
    plt.legend()
    plt.savefig("rsnm_butterfly.png", dpi=150)
    print("saved rsnm_butterfly.png")
except ImportError:
    print("matplotlib not installed; skipping the plot")