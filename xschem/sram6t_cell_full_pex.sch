v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 1590 320 1650 320 {
lab=#net1}
N 1650 320 1650 380 {
lab=#net1}
N 1460 320 1530 320 {
lab=#net2}
N 1460 320 1460 380 {
lab=#net2}
N 1560 360 1560 470 {
lab=#net3}
N 1500 410 1560 410 {
lab=#net3}
N 1560 410 1610 410 {
lab=#net3}
N 1460 440 1460 460 {
lab=#net4}
N 1460 460 1650 460 {
lab=#net4}
N 1650 440 1650 460 {
lab=#net4}
N 1650 410 1650 440 {
lab=#net4}
N 1460 410 1460 440 {
lab=#net4}
N 1650 260 1650 320 {
lab=#net1}
N 1650 260 1740 260 {
lab=#net1}
N 1460 280 1740 280 {
lab=#net2}
N 1460 280 1460 320 {
lab=#net2}
N 1650 460 1690 460 {
lab=#net4}
N 1690 300 1690 460 {
lab=#net4}
N 1690 300 1740 300 {
lab=#net4}
N 1710 320 1740 320 {
lab=GND}
N 1710 320 1710 530 {
lab=GND}
N 1360 240 1740 240 {
lab=#net5}
N 1360 570 1710 570 {
lab=GND}
N 1710 530 1710 570 {
lab=GND}
N 1560 530 1560 570 {
lab=GND}
N 1350 240 1350 310 {
lab=#net5}
N 1350 240 1360 240 {
lab=#net5}
N 1350 370 1350 570 {
lab=GND}
N 1350 570 1360 570 {
lab=GND}
N 1650 460 1650 480 {
lab=#net4}
N 1650 540 1650 570 {
lab=GND}
N 1560 300 1560 320 {
lab=#net4}
N 1560 300 1690 300 {
lab=#net4}
N 1420 280 1420 470 {
lab=#net2}
N 1420 280 1460 280 {
lab=#net2}
N 1750 360 1750 450 {
lab=#net1}
N 1720 360 1750 360 {
lab=#net1}
N 1650 360 1720 360 {
lab=#net1}
N 1750 510 1750 570 {
lab=GND}
N 1700 570 1750 570 {
lab=GND}
N 1420 530 1420 570 {
lab=GND}
N 1230 570 1350 570 {
lab=GND}
N 1150 570 1230 570 {
lab=GND}
N 1150 260 1650 260 {
lab=#net1}
N 1150 260 1150 270 {
lab=#net1}
N 1150 480 1150 570 {
lab=GND}
N 1230 480 1230 570 {
lab=GND}
N 1230 280 1230 420 {
lab=#net6}
N 1230 280 1250 280 {
lab=#net6}
N 1310 280 1420 280 {
lab=#net2}
N 1150 330 1150 420 {
lab=#net7}
N 1110 190 1110 300 {
lab=#net8}
N 1110 190 1280 190 {
lab=#net8}
N 1280 190 1280 240 {
lab=#net8}
N 1030 300 1110 300 {
lab=#net8}
N 1080 240 1260 240 {
lab=GND}
N 1080 240 1080 320 {
lab=GND}
N 1080 320 1110 320 {
lab=GND}
N 1030 360 1030 570 {
lab=GND}
N 1030 570 1150 570 {
lab=GND}
N 1110 320 1110 570 {
lab=GND}
C {gnd.sym} 1530 570 0 0 {name=l1 lab=GND}
C {vsource.sym} 1350 340 0 0 {name="VWL" value="PWL(0 0 20n 0 20.1n 1.8 30n 1.8 30.1n 0 70n 0 70.1n 1.8 72n 1.8 72.1n 0 120n 0 120.1n 1.8 130n 1.8 130.1n 0 170n 0 170.1n 1.8 172n 1.8 172.1n 0 200n 0)"}
C {vsource.sym} 1560 500 0 0 {name="V3" value="PWL(0 0 10n 0 10.1n 1.8 50n 1.8 50.1n 0 60n 0 60.1n 1.8 90n 1.8 90.1n 0 110n 0 110.1n 1.8 150n 1.8 150.1n 0 160n 0 160.1n 1.8 190n 1.8 190.1n 0 200n 0)"
}
C {vsource.sym} 1650 510 0 0 {name=V5 value=1.8}
C {code.sym} 2150 160 0 0 {name=TT_MODELS only_toplevel=true value=".lib /home/romim/.ciel/sky130A/libs.tech/ngspice/sky130.lib.spice tt"}
C {code_shown.sym} 2040 310 0 0 {name=SPICE only_toplevel=false value=".model SWITCH1 SW(Ron=10 Roff=1e12 Vt=0.9 Vh=0.1)

.ic v(net9)=1.8 v(net10)=0 v(net1)=1.8 v(net2)=1.8

.control
tran 1p 200n uic

plot v(net3) v(net8) v(net5)
plot v(net5) v(net9) v(net10)
plot v(net7) v(net6)
plot v(net1) v(net2)

let dq  = v(net9) - v(net10)
let bld = abs(v(net1) - v(net2))
plot bld

let idd = -i(v5)
let pdd = idd * v(net4)

* standby leakage: cell idle, WL low, bitlines floating at 1.8 V
meas tran i_standby avg idd from=62n to=68n
meas tran p_standby avg pdd from=62n to=68n

* whole 200 ns sequence
meas tran p_avg avg pdd from=1n to=200n
meas tran i_peak_a max idd from=12n to=110n
meas tran i_peak_b max idd from=112n to=200n
meas tran i_drv max idd from=11n to=11.5n

* supply energy of each operation cycle (operation + bitline restore)
meas tran e_write0 integ pdd from=20n  to=60n
meas tran e_read0  integ pdd from=70n  to=110n
meas tran e_write1 integ pdd from=120n to=160n
meas tran e_read1  integ pdd from=170n to=200n

plot idd


* write access times
meas tran t_write0 trig v(net5) val=0.9 rise=1 td=15n  targ dq val=0 fall=1 td=15n
meas tran t_write1 trig v(net5) val=0.9 rise=1 td=115n targ dq val=0 rise=1 td=115n
* read access times (100 mV bitline differential)
meas tran t_read0 trig v(net5) val=0.9 rise=1 td=60n  targ bld val=0.1 rise=1 td=60n
meas tran t_read1 trig v(net5) val=0.9 rise=1 td=160n targ bld val=0.1 rise=1 td=160n

* did the data survive? expected: 0, 0, 1.8, 1.8
meas tran q_after_w0 find v(net9) at=45n
meas tran q_after_r0 find v(net9) at=100n
meas tran q_after_w1 find v(net9) at=145n
meas tran q_after_r1 find v(net9) at=199n
.endc

.save all"}
C {/home/romim/projects/6T_SRAM/sram6t_cell.sym} 1890 280 0 0 {name=x1}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1480 410 2 0 {name=M2
W=1
L=0.15
nf=1
mult=1

model=pfet_01v8
spiceprefix=X
}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1560 340 3 0 {name=M3
W=1
L=0.15
nf=1
mult=1

model=pfet_01v8
spiceprefix=X
}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 1630 410 2 1 {name=M4
W=1
L=0.15
nf=1
mult=1

model=pfet_01v8
spiceprefix=X
}
C {capa.sym} 1420 500 0 0 {name=CBLB
m=1
value=200f
footprint=1206
device="ceramic capacitor"}
C {capa.sym} 1750 480 0 0 {name=CBL
m=1
value=200f
footprint=1206
device="ceramic capacitor"}
C {vsource.sym} 1150 450 0 0 {name=VBL value="PWL(0 0 100n 0 100.1n 1.8 200n 1.8)"}
C {vsource.sym} 1230 450 0 0 {name="VBLB"
value="PWL(0 1.8 100n 1.8 100.1n 0 200n 0)"}
C {switch_ngspice.sym} 1150 300 0 0 {name=S1 model=SWITCH1}
C {switch_ngspice.sym} 1280 280 1 0 {name=S2 model=SWITCH1}
C {vsource.sym} 1030 330 0 0 {name=VWE value="PWL(0 0 11n 0 11.1n 1.8 40n 1.8 40.1n 0 111n 0 111.1n 1.8 140n 1.8 140.1n 0 200n 0)"}
