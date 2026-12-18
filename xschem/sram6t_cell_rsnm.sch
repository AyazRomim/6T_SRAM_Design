v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 980 -360 980 -330 {
lab=GND}
N 980 -550 980 -520 {
lab=VDD}
N 980 -490 980 -390 {
lab=Q}
N 870 -520 940 -520 {
lab=xxx}
N 870 -520 870 -360 {
lab=xxx}
N 870 -360 940 -360 {
lab=xxx}
N 980 -440 1130 -440 {
lab=Q}
N 530 -610 980 -610 {
lab=VDD}
N 980 -610 980 -550 {
lab=VDD}
N 750 -640 750 -610 {
lab=VDD}
N 530 -300 980 -300 {
lab=GND}
N 980 -330 980 -300 {
lab=GND}
N 750 -300 750 -270 {
lab=GND}
N 350 -690 350 -480 {
lab=WL}
N 350 -690 1160 -690 {
lab=WL}
N 1160 -690 1160 -480 {
lab=WL}
N 310 -690 360 -690 {
lab=WL}
N 270 -440 320 -440 {
lab=BLB}
N 270 -640 270 -440 {
lab=BLB}
N 270 -640 270 -260 {
lab=BLB}
N 1190 -440 1250 -440 {
lab=BL}
N 1250 -650 1250 -440 {
lab=BL}
N 1250 -650 1250 -260 {
lab=BL}
N 530 -360 530 -300 {
lab=GND}
N 530 -510 530 -420 {
lab=QB}
N 530 -610 530 -570 {
lab=VDD}
N 570 -540 640 -540 {
lab=xxx}
N 640 -540 640 -390 {
lab=xxx}
N 570 -390 640 -390 {
lab=xxx}
N 380 -440 530 -440 {
lab=QB}
N 460 -480 460 -440 {
lab=QB}
N 1060 -480 1060 -440 {
lab=Q}
N 530 -390 530 -360 {
lab=GND}
N 530 -570 530 -540 {
lab=VDD}
N 350 -440 350 -300 {
lab=GND}
N 350 -300 530 -300 {
lab=GND}
N 1160 -440 1160 -300 {
lab=GND}
N 980 -300 1160 -300 {
lab=GND}
N 100 -630 100 -540 {
lab=BLB}
N 100 -640 100 -630 {
lab=BLB}
N 100 -640 270 -640 {
lab=BLB}
N 1380 -660 1380 -560 {
lab=BL}
N 1250 -660 1380 -660 {
lab=BL}
N 1250 -660 1250 -650 {
lab=BL}
N 30 -690 30 -600 {
lab=WL}
N 30 -690 310 -690 {
lab=WL}
N 640 -470 690 -470 {
lab=xxx}
N 750 -610 750 -580 {
lab=VDD}
N 690 -230 700 -230 {
lab=GND}
N 700 -230 790 -230 {
lab=GND}
N 1380 -500 1380 -240 {
lab=GND}
N 1380 -240 1380 -230 {
lab=GND}
N 790 -230 1380 -230 {
lab=GND}
N 750 -520 750 -230 {
lab=GND}
N 100 -480 100 -230 {
lab=GND}
N 100 -230 690 -230 {
lab=GND}
N 30 -540 30 -230 {
lab=GND}
N 30 -230 100 -230 {
lab=GND}
N 690 -360 690 -230 {
lab=GND}
N 690 -470 690 -420 {
lab=xxx}
N 690 -470 870 -470 {
lab=xxx}
N 700 -230 700 -200 {
lab=GND}
N 690 -510 690 -470 {
lab=xxx}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 960 -360 0 0 {name=M1
W=2
L=0.15
nf=1 
mult=1
model=nfet_01v8
spiceprefix=X
}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 960 -520 0 0 {name=M2
W=1
L=0.15
nf=1
mult=1
model=pfet_01v8
spiceprefix=X
}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 550 -390 0 1 {name=M3
W=2
L=0.15
nf=1 
mult=1
model=nfet_01v8
spiceprefix=X
}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 1160 -460 1 0 {name=M4
W=1
L=0.15
nf=1 
mult=1
model=nfet_01v8
spiceprefix=X
}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/nfet_01v8.sym} 350 -460 3 1 {name=M5
W=1
L=0.15
nf=1 
mult=1
model=nfet_01v8
spiceprefix=X
}
C {/home/romim/.ciel/sky130A/libs.tech/xschem/sky130_fd_pr/pfet_01v8.sym} 550 -540 0 1 {name=M6
W=1
L=0.15
nf=1
mult=1
model=pfet_01v8
spiceprefix=X
}
C {opin.sym} 1060 -480 0 0 {name=p4 lab=Q}
C {opin.sym} 460 -480 2 0 {name=p5 lab=QB}
C {ipin.sym} 310 -690 0 0 {name=p1 lab=WL}
C {ipin.sym} 270 -640 0 0 {name=p3 lab=BLB}
C {ipin.sym} 1250 -650 0 0 {name=p6 lab=BL}
C {ipin.sym} 750 -640 0 0 {name=p7 lab=VDD}
C {gnd.sym} 700 -200 0 0 {name=l1 lab=GND}
C {vsource.sym} 100 -510 0 0 {name=V1 value="\{VDD\}" }
C {vsource.sym} 1380 -530 0 0 {name=V2 value="\{VDD\}" 
}
C {vsource.sym} 30 -570 0 0 {name=V3 value="\{VDD\}" }
C {vsource.sym} 690 -390 0 0 {name=VSweep1 value=0 }
C {vsource.sym} 750 -550 0 0 {name=V6 value="\{VDD\}" }
C {code.sym} 1420 -690 0 0 {name=TT_MODELS only_toplevel=false value=".lib /home/romim/.ciel/sky130A/libs.tech/ngspice/sky130.lib.spice sf"}
C {code_shown.sym} 1450 -500 0 0 {name=SPICE only_toplevel=false value=".param VDD=1.8
.temp 27

.control
set vsw = 1.8
dc VSweep1 0 $vsw 0.001
wrdata /home/romim/projects/6T_SRAM/rsnm_vtc.txt v(Q) v(QB)
plot v(Q) v(QB)
.endc
.save all"}
C {lab_pin.sym} 690 -510 0 0 {name=in sig_type=std_logic lab=xxx}
