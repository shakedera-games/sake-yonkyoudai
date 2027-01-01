// 10ますルーレットの台と針。M4ねじ1本（長さ10〜12mm）でとめる。刷る向き：台はうら返し、針は出っぱりを上
$fn=72; RD=96; RT=8; RITA=3; HT=4; BUMP=.6; KAMI=.3; YURU=.4;   // 直径、高さ、天板の厚み、針の厚み、こすれを減らす出っぱり、紙の厚み、上下のゆとり
module r_dai() difference() {                       // 使う向き（天板が上、z=0 が机）
  union() { translate([0,0,RT-RITA]) cylinder(d=RD,h=RITA); cylinder(d=16,h=RT-.01);
    difference() { cylinder(d=RD,h=RT-.01); translate([0,0,-1]) cylinder(d=RD-6,h=RT+2); } }
  translate([0,0,-1]) cylinder(d=3.7,h=RT+2); }
module r_hari() difference() {                      // 使う向き（出っぱりが下、z=0 が出っぱりの先）
  union() { translate([0,0,BUMP]) linear_extrude(HT) union() { circle(d=16); polygon([[0,-3.4],[27,-3],[27,-6.5],[37,0],[27,6.5],[27,3],[0,3.4]]); translate([-22,0]) circle(d=TAMA); translate([-22,-3.2]) square([22,6.4]); }
    cylinder(d=8,h=BUMP+.01); }
  translate([0,0,-1]) cylinder(d=4.5,h=HT+3); }
TAMA=14.9;
module r_dai_p() translate([0,0,RT]) rotate([180,0,0]) r_dai();
module r_hari_p() translate([0,0,HT+BUMP]) rotate([180,0,0]) r_hari();
module r_neji(L=12) translate([0,0,RT+KAMI+HT+BUMP+YURU-L]) cylinder(d=3.6,h=L);
module r_check(c) {
  if (c=="r_mawaru") intersection() { r_dai(); translate([0,0,RT+KAMI]) r_hari(); }          // 針は台に当たらない
  if (c=="r_neji12") intersection() { r_neji(12); translate([-50,-50,-50]) cube([100,100,50]); }   // 12mm のねじの先が、机に出ない
  if (c=="x_r_neji10") intersection() { translate([0,0,RT+KAMI+HT+BUMP+YURU-10]) cylinder(d=4,h=10); r_dai(); }   // 10mm でも台にかかる
}
