// RhizoGrid: logger box and probe segments for four depths
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// Each collar holds a pair of 6 mm graphite rods on a 20 mm stake at its marked depth. Seal the wire joints with epoxy.
include <oasis_lib.scad>
part = "all";  // "all" or one of: box-base, box-lid, probe-collar, stake-cap
module logger_base() {
  enc_base(130, 90, 38, glands=4);
  translate([18, 8, 2.3]) board_rails(64, 25.8);                       // ESP32-S3 DevKitC-1
  translate([22, 44, 2.3]) board_posts([[0,0],[34,0],[0,18],[34,18]]);  // microSD breakout
  translate([70, 46, 2.3]) board_posts([[0,0],[32,0],[0,17],[32,17]]);  // DS3231 module
}
module logger_lid() { enc_lid(130, 90); }

stake_d = 20.4; rod_d = 6.2;
module probe_collar() {
  difference() {
    union() { hull() for (x=[-18, 18]) translate([x, 0, 0]) cylinder(d=14, h=16); cylinder(d=28, h=16); }
    translate([0,0,-1]) cylinder(d=stake_d, h=20);
    for (x=[-18, 18]) { translate([x, 0, -1]) cylinder(d=rod_d, h=13); translate([x, 0, 11]) cylinder(d=2.2, h=10); }
    translate([0, -14, 8]) rotate([-90,0,0]) cylinder(d=3, h=10);
  }
}
module stake_cap() { difference() { cylinder(d=26, h=14); translate([0,0,3]) cylinder(d=stake_d, h=14); translate([0,0,-1]) cylinder(d=8, h=8); } }

if (part == "box-base") logger_base();
if (part == "box-lid") logger_lid();
if (part == "probe-collar") probe_collar();
if (part == "stake-cap") stake_cap();
if (part == "all") {
  translate([0, 0, 0]) logger_base();
  translate([0, 110, 0]) logger_lid();
  translate([175, 20, 0]) probe_collar();
  translate([175, 70, 0]) stake_cap();
}
