$fn=50;


module  box(x, y, z) {
    translate([(-(x - 2) / 2), (-(y - 2) / 2),0])
    minkowski(){
        cube([x - 2, y - 2, z - 1]);
        cylinder(r=2,h=1);
    };
}

module base(x, y, z, d=1.5) {
    translate([0, 0, 1.75]) cube([x - 6, y + d * 2 - 2, d +  2], center=true);
    difference() {
        box(x + d * 2, y + d * 2, z);
        translate([0, 0, z / 2 + d ]) cube([x , y, z], center = true);
        translate([x / 2 , 0, z - 1]) rotate([90, 0, 0]) cylinder(h = y - d * 2, r = .5, center=true);
        translate([-x / 2 , 0, z - 1]) rotate([90, 0, 0]) cylinder(h = y - d * 2, r = .5, center=true);
        translate([0, y / 2, z - 1]) rotate([0, 90, 0]) cylinder(h = x - d * 2, r = .5, center=true);
        translate([0, -y / 2, z - 1]) rotate([0, 90, 0]) cylinder(h = x - d * 2, r = .5, center=true);
        translate([0, -y / 2 - 1, d + 4.2]) rotate([90, 0, 0]) 
        hull(){
            translate([-2.7, 0, 0]) cylinder(h = d * 2 + 2, r = 1.6,center=true);
            translate([2.7, 0, 0]) cylinder(h = d * 2 + 2, r = 1.6,center=true);
        };
        translate([0, -y / 2 - 2.75 , d + 4.2]) rotate([90, 0, 0]) cube([13, 7 ,2], center=true);
        translate([0, -12.25, 8.40]) cube([10.2, 3, 5.4], center=true);
        translate([0, -12.25, 9.40]) cube([5, 5, 7.4], center=true);
        translate([x / 2, 0, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([x / 2, y * .333, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([x / 2, -y * .333, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([-x / 2, 0, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([-x / 2, y * 0.333, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([-x / 2, -y * 0.333, z / 2 + d]) cylinder(h = z, d = d, center=true);
    }
}

module spacer(x, y, z, d=1.5) {
    translate([0, 0, z / 2 + d ]) cube([x - .4 , y - .4, z], center = true);
        translate([x / 2, 0, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([x / 2, y * .333, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([x / 2, -y * .333, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([-x / 2, 0, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([-x / 2, y * .333, z / 2 + d]) cylinder(h = z, d = d, center=true);
        translate([-x / 2, -y * .333, z / 2 + d]) cylinder(h = z, d = d, center=true);
}

module lid(x, y, z, d=1.5, text="  HX711") {
    difference() {
        union() {
            box(x + d * 2, y + d * 2, d);
            cube([x - 0.4 , y - 0.4, d * 2], center=true);
            translate([x / 2 - 0.4, 0, -1]) rotate([90, 0, 0]) cylinder(h = y - d * 2 - 2, r = .5, center=true);   
            translate([-x / 2 + 0.4, 0, -1]) rotate([90, 0, 0]) cylinder(h = y - d * 2 - 2, r = .5, center=true);   
            translate([0, y / 2 - 0.4, -1]) rotate([0, 90, 0]) cylinder(h = x - d * 2 - 2, r = .5, center=true);
            translate([0, -y / 2 + 0.4, -1]) rotate([0, 90, 0]) cylinder(h = x - d * 2 - 2, r = .5, center=true);
        } 
        translate([0, -y / 2 + 4, 0]) cube([18, 6, d * 2 +2], center=true);
        translate([0,0,-d - 1]) rotate([0,0,90]) linear_extrude(2 * d + 2) text(text, font = "Liberation Sans", halign="center", valign="center");
    }
}

module upper_spacer(x, y, z) {
    difference() {
        spacer(x, y, z);
        translate([0, -y / 2 + 4, 3]) cube([18, 6, 6], center=true);
        translate([0, -y / 2 + 4 + 12.5, 1.5]) cube([18, 31, 6], center=true);
        translate([0, 0, 2.5]) cube([10, 47, 4], center=true);
        translate([0, .5, 2.5]) cube([12, 49, 4], center=true);
        translate([-7, -y / 2 + 4 + 6, 2.0]) cube([6, 6, 2.5], center=true);
        for(y=[-20:5:20]) translate([0, y, 0]) hull(){
            translate([-2.7, 0, 5]) cylinder(h =4, r = 1.6,center=true);
            translate([2.7, 0, 5]) cylinder(h =4, r = 1.6,center=true);
        };
    }
}

module lower_spacer(x, y, z) {
    difference() {
        spacer(x, y, z);
        translate([0, -y / 2 + 4, 3]) cube([15, 4, 6], center=true);
        translate([0, -y / 2 + 30, 3]) cube([15, 4, 6], center=true);
        translate([-x / 2 + 7, -y / 2 + 17, 6]) cube([2, 30, 2.5], center=true);
        translate([1, y / 2 - 18, 2.5]) cube([13, 28, 4], center=true);
        translate([0, y / 2, 2.5]) cube([9, 6, 4], center=true);
        translate([x / 2 - 1.4, 20, 1.5]) cube([2.0, y, 4], center=true);
        translate([-x / 2 + 1.4, 20, 1.5]) cube([2.0, y, 4], center=true);
        translate([0, y / 2, 3]) cube([4, 5, 6], center=true);
        translate([0, y / 2 - 9, 5.5]) cube([12.5, 16, 4], center=true);
        translate([0, y / 2 - 13, 1.5]) cube([18, 20, 4], center=true);
        for(y=[-16:5:0]) translate([0, y, 0]) hull(){
            translate([-2.7, 0, 4]) cylinder(h = 6, r = 1.6,center=true);
            translate([2.7, 0, 4]) cylinder(h = 6, r = 1.6,center=true);
        };
        for(y=[10:5.5:22]) translate([0, y, 0]) hull(){
            translate([-3.7, 0, 4]) cylinder(h = 6, r = 1.6,center=true);
            translate([3.7, 0, 4]) cylinder(h = 6, r = 1.6,center=true);
        };
    }
}

base(21, 51, 14.5);
translate([0, 0, 25]) lower_spacer(21, 51, 4);
translate([0, 0, 35]) upper_spacer(21, 51, 4);
translate([0, 0, 45]) lid(21, 51, 14);
