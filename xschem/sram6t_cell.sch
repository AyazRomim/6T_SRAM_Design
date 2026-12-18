v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 980 -360 980 -330 {
lab=VSS}
N 980 -550 980 -520 {
lab=VDD}
N 980 -490 980 -390 {
lab=Q}
N 870 -520 940 -520 {
lab=QB}
N 870 -520 870 -360 {
lab=QB}
N 870 -360 940 -360 {
lab=QB}
N 980 -440 1130 -440 {
lab=Q}
N 530 -610 980 -610 {
lab=VDD}
N 980 -610 980 -550 {
lab=VDD}
N 750 -640 750 -610 {
lab=VDD}
N 530 -300 980 -300 {
lab=VSS}
N 980 -330 980 -300 {
lab=VSS}
N 750 -300 750 -270 {
lab=VSS}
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
lab=VSS}
N 530 -510 530 -420 {
lab=QB}
N 530 -610 530 -570 {
lab=VDD}
N 570 -540 640 -540 {
lab=Q}
N 640 -540 640 -390 {
lab=Q}
N 570 -390 640 -390 {
lab=Q}
N 640 -440 980 -440 {
lab=Q}
N 530 -460 870 -460 {
lab=QB}
N 380 -440 530 -440 {
lab=QB}
N 460 -480 460 -440 {
lab=QB}
N 1060 -480 1060 -440 {
lab=Q}
N 530 -390 530 -360 {
lab=VSS}
N 530 -570 530 -540 {
lab=VDD}
N 350 -440 350 -300 {
lab=VSS}
N 350 -300 530 -300 {
lab=VSS}
N 1160 -440 1160 -300 {
lab=VSS}
N 980 -300 1160 -300 {
lab=VSS}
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
C {ipin.sym} 750 -270 0 0 {name=p8 lab=VSS}
