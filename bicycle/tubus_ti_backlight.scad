$fn=45;
difference() {
  translate([0, 0, -0.5]) minkowski() {
    cube([7,20,13], center=true);
    cylinder(h = 1, r = 2.5);
  }
  rotate([0, 90, 0]) cylinder(h=17, r=5, center=true);
  translate([0, 8.5, 0]) cylinder(h = 27, r = 2.75, center=true);
  translate([0, -8.5, 0]) cylinder(h = 27, r = 2.75, center=true);
  translate([0, 0, 11.0]) cube([17,37,23], center=true);
}
