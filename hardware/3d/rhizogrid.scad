// RhizoGrid: logger box and probe segments for four depths (revision 3: rounded, ribbed, lighter parts)
// CAD drafted and rendered to STL. Not sliced or printed. Licence: CERN-OHL-P-2.0.
// Each collar holds a pair of 6 mm graphite rods on a 20 mm stake at its marked depth. Seal the wire joints with epoxy.
// Revision 3 (2026-12-18): holes, seats, fits and overall sizes are unchanged; checked with parts_check.json.
include <oasis_lib.scad>
part = "all";  // "all" or one of: box-base, box-lid, probe-collar, stake-cap

// ---------- revision 3 helpers ----------
// Prism with a 0.6 mm chamfer on the bed edge and a softened top edge; children() is a convex 2D shape.
module soft_prism(h, c=0.6, t=0.8) {
  hull() {
    linear_extrude(height=c) offset(delta=-c) children();
    translate([0, 0, c]) linear_extrude(height=h - c - t) children();
    translate([0, 0, h - eps]) linear_extrude(height=eps) offset(delta=-t) children();
  }
}
// Lid-post ears end in a corbel (55 degrees, prints without support) instead of running down to the bed.
module ear_relief(ix, iy, iz, wall=2.4, drop=18) {
  ox = ix + 2*wall; oy = iy + 2*wall; z0 = iz + wall - drop;
  for (p = lid_posts(ox, oy)) {
    n = p[1] < 0 ? [0, -1] : p[1] > oy ? [0, 1] : [1, 0];          // outward normal of that wall
    w = n[0] == 0 ? [p[0], n[1] < 0 ? 0 : oy] : [ox, p[1]];          // point on the wall face
    translate([w[0], w[1], 0]) rotate([0, 0, atan2(n[1], n[0])])    // local x = outward
      rotate([90, 0, 0]) linear_extrude(height=20, center=true)
        polygon([[0, -1], [0, z0], [8, z0 + 8*tan(55)], [10, z0 + 8*tan(55)], [10, -1]]);
  }
}

module logger_base() {
  difference() { enc_base(130, 90, 38, glands=4); ear_relief(130, 90, 38); }
  translate([18, 8, 2.3]) board_rails(64, 25.8);                       // ESP32-S3 DevKitC-1
  translate([22, 44, 2.3]) board_posts([[0,0],[34,0],[0,18],[34,18]]);  // microSD breakout
  translate([70, 46, 2.3]) board_posts([[0,0],[32,0],[0,17],[32,17]]);  // DS3231 module
}
module logger_lid() { enc_lid(130, 90); }

stake_d = 20.4; rod_d = 6.2;
// Collar: a 2.4 mm ring round the stake, a pad for the set screw and two rod bosses joined by
// filleted webs on a thin foot flange; the bosses taper above the 12 mm rod sockets (was one solid lozenge).
boss_c = 18.7; boss_r = 6.3;        // outer tip stays at x = 25, rod wall 3.2 mm
module pad_2d() { hull() for (x=[-2, 2], y=[-12, -7]) translate([x, y]) circle(r=2); }   // set-screw pad
module collar_2d(bosses=true) {
  offset(r=-2) offset(r=2) union() {
    circle(d=25.2);
    if (bosses) { for (s=[-1, 1]) translate([s * boss_c, 0]) circle(r=boss_r); square([30, 6], center=true); }
    else pad_2d();
  }
}
module probe_collar() {
  difference() {
    union() {
      soft_prism(1.8, t=0.8) hull() { circle(d=28); for (x=[-18, 18]) translate([x, 0]) circle(d=14); }  // foot flange
      soft_prism(16) circle(d=25.2);
      soft_prism(16) pad_2d();
      for (s=[-1, 1]) translate([s * boss_c, 0, 0]) hull() {
        soft_prism(12.5, t=0.01) circle(r=boss_r);
        translate([-s * 0.7, 0, 0]) cylinder(r=3.6, h=16);
      }
      translate([0, 0, 0.6]) linear_extrude(height=11.9) collar_2d(true);    // fillets
      translate([0, 0, 0.6]) linear_extrude(height=14.6) collar_2d(false);
    }
    translate([0,0,-1]) cylinder(d=stake_d, h=20);
    for (x=[-18, 18]) { translate([x, 0, -1]) cylinder(d=rod_d, h=13); translate([x, 0, 11]) cylinder(d=2.2, h=10); }
    translate([0, -14, 8]) rotate([-90,0,0]) cylinder(d=3, h=10);
  }
}
// Cap: chamfered, softened rim and twelve shallow grip flutes (wall stays 2.4 mm at the flutes).
module stake_cap() {
  difference() {
    rotate_extrude($fn=96) polygon([[0, 0], [12.4, 0], [13, 0.6], [13, 13.2], [12.2, 14], [0, 14]]);
    translate([0,0,3]) cylinder(d=stake_d, h=14);
    translate([0,0,-1]) cylinder(d=8, h=8);
    for (a=[15:30:345]) rotate(a) hull() for (z=[3, 11]) translate([14.1, 0, z]) sphere(r=1.5, $fn=24);
  }
}

mat_scale() if (part == "box-base") logger_base();
mat_scale() if (part == "box-lid") logger_lid();
mat_scale() if (part == "probe-collar") probe_collar();
mat_scale() if (part == "stake-cap") stake_cap();
mat_scale() if (part == "all") {
  translate([0, 0, 0]) logger_base();
  translate([0, 110, 0]) logger_lid();
  translate([175, 20, 0]) probe_collar();
  translate([175, 70, 0]) stake_cap();
}
