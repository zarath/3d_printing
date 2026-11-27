$fn=60;
module a() {
    difference() {
        cube([50, 16, 9], center = true);
        cube([52, 1, 11], center = true);
        translate([0, -5, 0]) rotate([90, 0, 0]) cylinder($fn = 6,h = 10, r = 4, center = true);
        translate([-9.5, -10.5, 0]) rotate([90, 0, 0]) cylinder(h = 10, r = 3.9, center = true);
        translate([9.5, -10.5, 0]) rotate([90, 0, 0]) cylinder(h = 10, r = 3.9, center = true);
        translate([-21, 0, 0]) rotate([90, 0, 0]) cylinder(h = 18, r = 2.2, center = true);
        translate([21, 0, 0]) rotate([90, 0, 0]) cylinder(h = 18, r = 2.2, center = true);
        cylinder(h = 11, r = 3, center = true);
    }
}

difference() {
    a();
    translate([0, -9, 0]) cube([52, 18, 11], center = true);
    // translate([0, 9, 0]) cube([52, 18, 11], center = true);
}
