// サケの四きょうだいのコマ。全部、ねかせて刷る
use <rulet.scad>
PART="all"; CASE=""; $fn=48;
module fuchi(r=.6) offset(r=r) offset(delta=-r) children();
module sakana() difference() {
  linear_extrude(9.4) intersection() { translate([-40,0]) square(90); fuchi(.7) union() { translate([0,6.4]) scale([1.55,1]) circle(7.6); polygon([[9,8.6],[17.5,14.6],[15.6,7],[17.5,0],[9,3.4]]); polygon([[-4,12],[1,17.4],[5,12.4]]); } }
  for (z=[-2,8.4]) { translate([-7.4,8,z]) cylinder(d=2.4,h=3); translate([-3.4,6.4,z]) difference() { cylinder(d=9,h=3); translate([-1.6,0,-1]) cylinder(d=9,h=5); } } }   // 目とえらは両面（川は右にも左にも進むので。）
module kuma() difference() {
  linear_extrude(12) intersection() { translate([-30,0]) square(80); fuchi(.7) union() { translate([0,19]) circle(8); for (s=[-1,1]) translate([s*6.4,25.4]) circle(3.4); hull() for (s=[-1,1]) { translate([s*5,3]) circle(5.6); translate([s*4,12]) circle(5); } for (s=[-1,1]) hull() { translate([s*7,12]) circle(2.8); translate([s*11.4,17]) circle(2.8); } } }
  for (s=[-1,1]) translate([s*3.2,21,11]) cylinder(d=2.2,h=3); translate([0,17,11]) scale([1.4,1,1]) cylinder(d=2.8,h=3); }
module tairyoku() difference() { cylinder(d=10.4,h=5); translate([0,0,4]) cylinder(d=5,h=2,$fn=6); }
module hi() difference() { linear_extrude(5) union() { circle(d=11); for (a=[0:45:315]) rotate(a) translate([5,-1.3]) square([3,2.6]); } for (s=[-1,1]) translate([s*2,1.2,4]) cylinder(d=1.8,h=2); }
if (PART=="sakana") sakana(); if (PART=="kuma") kuma(); if (PART=="tairyoku") tairyoku(); if (PART=="hi") hi(); if (PART=="r_dai") r_dai_p(); if (PART=="r_hari") r_hari_p();
if (PART=="check") r_check(CASE);
