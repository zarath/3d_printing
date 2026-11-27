$fn=45;
use <threadlib/threadlib.scad>

// difference() {
//   translate([0, 0, -0.5]) minkowski() {
//     cube([10,30,23], center=true);
//     cylinder(h = 1, r = 2.5);
//   }
//   rotate([0, 90, 0]) cylinder(h=17, r=7.5, center=true);
//   translate([0, 12, 0]) cylinder(h = 27, r = 2.25, center=true);
//   translate([0, 12, -11]) cylinder(h = 5, r = 3.75, center=true);
//   translate([0, -12, 0]) cylinder(h = 27, r = 2.25, center=true);
//   translate([0, -12, -11]) cylinder(h = 5, r = 3.75, center=true);
//   translate([0, 0, 11.0]) cube([17,37,23], center=true);
// }

difference() {
  translate([0, 0, -0.5]) minkowski() {
    cube([10,30,23], center=true);
    cylinder(h = 1, r = 2.5);
  }
  rotate([0, 90, 0]) cylinder(h=17, r=7.5, center=true);
  // translate([0, 12, 0]) cylinder(h = 27, r = 2.25, center=true);
  // translate([0, 12, -11]) cylinder(h = 5, r = 3.75, center=true);
  // translate([0, -12, 0]) cylinder(h = 27, r = 2.25, center=true);
  // translate([0, -12, -11]) cylinder(h = 5, r = 3.75, center=true);
  translate([0, 12, -12]) tap($fn=60, "M4", turns=16);
  translate([0, -12, -12]) tap($fn=60, "M4", turns=16);
  translate([0, 0, 11.0]) cube([17,37,23], center=true);
}
