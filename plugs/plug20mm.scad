$fn= 60;

translate([1, 1, 0]) minkowski() {
  cube([18, 18, 3]);
  cylinder(h = 2, r = 1, center = false);
}

translate([3, 3, 0]) minkowski() {
  cube([14, 14, 5]);
  cylinder(h = 7.5, r = 1, center = false);
}

