$fn=96;

difference() {
  union() {
    cylinder(h = 10, d = 18);
    cylinder(h = 5, d = 18.5);
  }
    translate([0,0,-1]) cylinder(h = 12, d = 12);
}

