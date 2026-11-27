$fn=30;

module plate() {
    difference() {
        cube([32, 105, 2], center=true);
        translate([0, -42, -2]) cylinder(h = 4, r = 2.0);
        translate([0, -16, -2]) cylinder(h = 4, r = 2.0);
        translate([0, -1, -2]) cylinder(h = 4, r = 2.0);
        translate([0, 14, -2]) cylinder(h = 4, r = 2.0);
        translate([0, 29, -2]) cylinder(h = 4, r = 2.0);
        translate([0, 44, -2]) cylinder(h = 4, r = 2.0);

        translate([0, -32, -2]) cylinder(h = 4, r = 1.5);
        
        translate([-8, -42, -2]) cylinder(h = 4, r = 1.75);
        translate([-8, 44, -2]) cylinder(h = 4, r = 1.75);
    };
}

module spacer() {
    difference() {
        cylinder(h = 5, r = 4.0);
        translate([0, 0, -1]) cylinder(h = 7, r = 1.75);
    };
}

module knob() {
    difference() {
        union() {
            cylinder(h=2.0, r = 3);
            translate([0, 0, 2]) cylinder(h=2, r1 = 3, r2 = 1.8);
            cylinder(h=8.0, r = 1.8);
        }
        translate([0, 0, -1]) cylinder(h=2, r = 1.5);
    }
}

plate();
translate([-21, -27, -1]) knob();
translate([-21, -20, -1]) knob();
translate([-21, -13, -1]) knob();
translate([-21, -6, -1]) knob();
translate([-21, 1, -1]) knob();
translate([-21, 8 , -1]) knob();
translate([-21, 16, -1]) spacer();
translate([-21, 25, -1]) spacer();