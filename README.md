# 6T SRAM Cell in SkyWater SKY130: Design, Characterization and Layout

An open-source, end-to-end design of a single-bit six-transistor (6T) SRAM cell in the SkyWater SKY130A process: schematic, transistor sizing, read stability, timing, power, PVT corners, physical layout, DRC, LVS and post-layout (parasitic-capacitance) simulation. Everything was done with open-source tools: xschem, ngspice, GAW, Magic and Netgen.

All results are from simulation. They are not silicon measurements.

## Results at a glance

| Metric (TT, 27 °C, 1.8 V) | Value |
|---|---|
| Read static noise margin (RSNM) | 411.8 mV (22.9 % of VDD) |
| Read access time | 72.9 ps |
| Write access time (Q/QB crossover) | 49.0 ps |
| Standby current / power | 323 pA / 0.58 nW |
| Energy per write / read | 682 fJ / 660 fJ |
| Average power over the test sequence | 13.4 µW |
| Layout size | 10.255 µm x 6.800 µm = 69.7 µm² |
| DRC | 0 errors |
| LVS | Circuits match uniquely |

![Final layout in Magic](Screenshots/layout.png)

## Project structure

```
Screenshots/   figures used in this README
xschem/        schematics and testbenches
spice/         testbench, LVS and post-layout netlists
layout/        Magic layout (sram6t_Cell.mag)
scripts/       rsnm_calc.py, the RSNM extraction script
results/       printed simulation results (7 corners, schematic vs post-layout)
docs/          full project report
```

## Overview

### Why this project

SRAM cells set the area, speed and stability of on-chip memory. A 6T cell has two conflicting jobs: during a read, the access transistor must not disturb the stored bit (read stability), and during a write, it must overpower the pull-up on the node holding a 1 (write-ability). The transistor sizing decides the balance. This project designs the cell with a justified sizing, verifies it, and carries it all the way to a verified layout.

### Key features

- Sizing chosen from a read-SNM sweep, not declared: pull-down 2.0 µm, access 1.0 µm, pull-up 1.0 µm, L = 0.15 µm (cell ratio beta = 2, pull-up ratio gamma = 1).
- Functional verification of read and write for both data polarities.
- Read SNM extracted with the butterfly-curve method and a Python script.
- Read time, write time, standby current, energy per operation and power.
- Seven PVT corners (SS, FF, SF, FS at the stated voltages and temperatures).
- Layout drawn in Magic, 0 DRC errors, LVS clean, and a post-layout comparison.

## Basic principles

- **6T cell:** two cross-coupled inverters store the bit on nodes Q and QB. Two NMOS access transistors, gated by the wordline (WL), connect Q and QB to the bitlines BL and BLB.
- **Cell ratio (beta):** pull-down W/L divided by access W/L. A higher beta makes the read more stable.
- **Pull-up ratio (gamma):** pull-up W/L divided by access W/L. It is kept at or below 1 so the write can overpower the pull-up.
- **Read static noise margin:** the largest noise voltage the cell tolerates at its storage nodes during a read. It is taken from the butterfly curves as the side of the largest square that fits in the smaller eye. The method follows Seevinck et al. (IEEE JSSC, 1987).

## Detailed design

### Cell and testbench

| Device | Role | W (µm) | L (µm) |
|---|---|---|---|
| XM1, XM3 | Pull-down NMOS | 2.0 | 0.15 |
| XM4, XM5 | Access NMOS | 1.0 | 0.15 |
| XM2, XM6 | Pull-up PMOS | 1.0 | 0.15 |
| Precharge / equalizer PMOS (3) | Restore the bitlines | 1.0 | 0.15 |

![6T cell schematic](Screenshots/cell_schematic.png)

The testbench adds a precharge and equalizer (active low), write drivers (10 Ω switches, enabled by WE) and a 200 fF load on each bitline (an assumption, not a PDK value). The 200 ns sequence is: write 0 (20 to 30 ns), read 0 (70 to 72 ns), write 1 (120 to 130 ns), read 1 (170 to 172 ns). Transient step: 1 ps.

![Testbench schematic](Screenshots/testbench_schematic.png)

### Sizing sweep (read SNM versus pull-down width, TT)

| Pull-down W (µm) | beta | RSNM (mV) | Gain vs previous (mV/µm) | Output low level (mV) |
|---|---|---|---|---|
| 1.0 | 1.0 | 300.5 | n/a | 282.3 |
| **2.0 (chosen)** | **2.0** | **411.8** | 111 | 148.7 |
| 2.5 | 2.5 | 443.1 | 62 | 120.8 |
| 3.0 | 3.0 | 465.7 | 45 | 101.8 |
| 4.0 | 4.0 | 495.3 | 30 | 76.7 |

Read SNM rises with width, but each extra micrometre buys less. 2.0 µm (beta = 2) is the smallest tested size above the 22 % of VDD goal (about 396 mV), and wider pull-downs mostly cost area.

| W = 1.0 µm | W = 2.0 µm | W = 2.5 µm |
|---|---|---|
| ![](Screenshots/butterfly_w1.0.png) | ![](Screenshots/butterfly_w2.0.png) | ![](Screenshots/butterfly_w2.5.png) |

| W = 3.0 µm | W = 4.0 µm | RSNM versus width |
|---|---|---|
| ![](Screenshots/butterfly_w3.0.png) | ![](Screenshots/rsnm_butterfly_w4.0.png) | ![](Screenshots/rsnm_vs_width.png) |

![RSNM test circuit](Screenshots/rsnm_test_circuit.png)

## Simulation results

### Functional verification (TT)

All four operations pass, and the stored node keeps its value after each read (worst leftover on a stored 0: 0.10 µV at TT).

![Full test sequence at TT](Screenshots/tt_full_sequence.png)

A separate test with five write pulses of different widths, down to a few tenths of a nanosecond, also wrote correctly:

![Five-pulse write test](Screenshots/write_5pulse_test.png)

| Read 0 (WL high 5 ns) | Read 1 (WL high 5 ns) |
|---|---|
| ![](Screenshots/read0_check.jpg) | ![](Screenshots/read1_check.jpg) |

### Timing (TT)

Read access time: WL crossing VDD/2 to a 100 mV bitline differential, 72.9 ps. Write access time: WL crossing VDD/2 to the Q/QB crossover, 49.0 ps. The write time is a crossover time, not the time to full swing.

| Read edge | Write edge |
|---|---|
| ![](Screenshots/read_edge_zoom.png) | ![](Screenshots/write_edge_zoom.png) |

Timestep check: the TT and SS 125 °C cases were run at 10 ps and 1 ps, and the read and write times differed by 0.3 ps or less.

### Power (TT)

Energy per operation is dominated by recharging the 200 fF bitline (C·V² = 648 fJ). The peak supply current is 239 µA, the precharge turning on. A separate, few-ps-wide spike of about 300 µA appears when the ideal write-driver switch connects the bitline. It depends on the timestep and the idealised driver, so it is excluded from the peak figure.

| Supply current | Write-driver spike (zoom) |
|---|---|
| ![](Screenshots/supply_current.png) | ![](Screenshots/write_driver_spike.png) |

### PVT corners

Seven runs: 1 ps step, timing trigger at VDD/2 of each corner, peak current without the write-driver edge. All corners read and write correctly and keep their data.

| Corner | VDD / T | RSNM (mV) | % VDD | t_read (ps) | t_write (ps) | I_standby | P_avg (µW) | E_wr / E_rd (fJ) | I_peak (µA) |
|---|---|---|---|---|---|---|---|---|---|
| TT | 1.8 V / 27 °C | 411.8 | 22.9 | 72.9 | 49.0 | 323 pA | 13.4 | 682 / 660 | 239 |
| SS | 1.62 V / 125 °C | 388.8 | 24.0 | 122.2 | 66.9 | 712 pA | 10.6 | 553 / 506 | 153 |
| SS | 1.62 V / −40 °C | 399.2 | 24.6 | 99.0 | 56.1 | 5.1 pA | 10.8 | 548 / 533 | 119 |
| FF | 1.98 V / −40 °C | 433.8 | 21.9 | 49.3 | 38.3 | 244 pA | 16.2 | 827 / 798 | 361 |
| FF | 1.98 V / 125 °C | 359.6 | 18.2 | 58.2 | 45.4 | 264 nA | 17.0 | 865 / 821 | 374 |
| SF | 1.8 V / 27 °C | 344.1 | 19.1 | 60.7 | 38.8 | 12.6 pA | 13.4 | 678 / 661 | 173 |
| FS | 1.8 V / 27 °C | 471.7 | 26.2 | 88.6 | 60.6 | 21.8 nA | 13.5 | 689 / 658 | 308 |

Worst cases among these seven runs (not necessarily the whole PVT space): read and write time at SS 125 °C, lowest RSNM in millivolts at SF, lowest RSNM as a share of VDD and highest leakage at FF 125 °C.

| SS, 1.62 V, 125 °C | SF and FS butterflies |
|---|---|
| ![](Screenshots/ss_125c_full_sequence.png) | ![](Screenshots/butterfly_sf_corner.png) ![](Screenshots/butterfly_fs_corner.png) |

## Layout, DRC, LVS and post-layout

### Layout

The six transistors come from the PDK device generators, with two metal layers for the Q/QB cross-coupling (Q in metal1, QB in metal2), tall metal2 bars for BL and BLB, a VSS bar along the bottom, a metal1 VDD connection under the PMOS pair, and the wordline over the top. One n+ tap in the shared n-well ties it to VDD, and two p+ taps tie the substrate to VSS. The layout is not compacted: its area is far larger than the foundry's dense SRAM bitcell.

| Floorplan | Floorplan with taps |
|---|---|
| ![](Screenshots/floorplan.png) | ![](Screenshots/floorplan_taps.png) |

### DRC

0 errors (`drc check`, `drc count`). Two kinds of errors came up while drawing and were resolved: metal1 minimum area on the gate pads, and the n-tap contact enclosure rules.

![DRC result](Screenshots/drc_zero.png)

### LVS

Netgen reports that the extracted layout and the schematic have 6 devices and 7 nets and "Circuits match uniquely". The "match with 5 symmetries" note is expected for a symmetric cell.

![LVS result](Screenshots/lvs_result.png)

### Post-layout comparison (TT, 1 ps)

Capacitance-only extraction (21 capacitors): wire resistance was not extracted, so this is not a full RC extraction.

| Metric | Schematic | Post-layout | Change |
|---|---|---|---|
| Write access time | 49.0 / 49.0 ps | 62.6 / 62.5 ps | +28 % |
| Read access time | 72.9 / 72.9 ps | 73.1 / 73.0 ps | +0.2 % |
| Standby current | 322.6 pA | 322.6 pA | none |
| Energy per write | 682 / 682 fJ | 697 / 697 fJ | +2.2 % |
| Energy per read | 660 / 660 fJ | 665 / 665 fJ | +0.7 % |
| Average power | 13.39 µW | 13.60 µW | +1.6 % |
| Peak supply current | 239.2 µA | 239.3 µA | none |

![Post-layout full sequence](Screenshots/postlayout_waveform.png)

## Limitations

- Simulation only; no silicon measurements.
- The 200 fF bitline, the 100 mV read threshold and the 22 % of VDD RSNM target are assumptions.
- Corners are global; no Monte Carlo mismatch analysis.
- Only 7 corner, voltage and temperature combinations were run.
- Hold SNM and write margin were not measured. Write time is a crossover time.
- Post-layout is capacitance-only, at TT only.
- The layout is not compacted, and there is no wordline driver or sense amplifier.

## How to reproduce

Tools: xschem, ngspice, GAW, Magic, Netgen, Python 3 with numpy and matplotlib, and the SkyWater SKY130A PDK (not included). Record your versions here:

```
Ubuntu 24.04.5 LTS (WSL2)
xschem 3.4.4
ngspice 42
GAW 20220315
Magic 8.3.709
Netgen 1.5.133
SKY130A PDK 1e3554706ddbb2529193bdabbc7128296f3cb44a (2026.10.01)
Python 3.12.0, numpy 2.5.5, matplotlib 3.11.2 (RSNM script, run on Windows)
```

1. **Simulation:** in xschem, netlist the testbench, set the corner on the `.lib` line, `.param VDD`, `.temp` and `set half` (VDD/2), then in ngspice `source` the netlist. Transient: `.tran 1p 200n uic`.
2. **RSNM:** run the RSNM test circuit, then `python3 scripts/rsnm_calc.py rsnm_vtc.txt`.
3. **Layout:** `magic -rcfile $PDK_ROOT/$PDK/libs.tech/magic/sky130A.magicrc` with `PDK_ROOT=$HOME/.ciel` and `PDK=sky130A`. Check DRC with `drc check` and `drc count`.
4. **LVS:**
   ```
   extract all
   ext2spice lvs
   ext2spice
   netgen-lvs -batch lvs "<layout>.spice sram6t_Cell" "sram6t_cell_sch.spice sram6t_cell" ~/.ciel/sky130A/libs.tech/netgen/sky130A_setup.tcl
   ```
5. **Post-layout:**
   ```
   ext2spice default
   extract do capacitance
   extract all
   ext2spice cthresh 0
   ext2spice rthresh 0
   ext2spice subcircuit top on
   ext2spice
   ```
   Rename the extracted subcircuit to `sram6t_pex` (ngspice ignores case) and wrap it in the testbench.

## Documentation

The full report, with methodology, results and discussion, is in `docs/`.

## License

The files in this repository are released under the MIT License (see `LICENSE`). The SkyWater SKY130 PDK is not included and is distributed by SkyWater under the Apache License 2.0.

## About

Md. Abu Ayaz Romim
