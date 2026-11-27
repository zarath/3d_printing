$fn=50;


module  box(x, y, z) {
    translate([(-(x - 2) / 2), (-(y - 2) / 2),0])
    minkowski(){
        cube([x - 2, y - 2, z - 1]);
        cylinder(r=2,h=1);
    };
}

module de9 () {
    translate([0, -12.5, 0]) 
    rotate([90,0,90]) 
    linear_extrude(height = 20){
        circle(r = 1.75);
        translate([4.5, -3, 0]) 
            minkowski() {
            polygon(points = [[0.75, 0], [15.25, 0], [16, 6], [0, 6]]);
            circle(r = 2);
        };
        translate([25, 0, 0]) circle(r = 1.75);
    };
}

module bottom () {
    difference() {
        box(84, 34, 25);
        translate([-40, -10.5, 2]) cube([80, 21, 25]);
        translate([-40, -15, 12]) cube([30, 30, 14]);
        translate([-41, -16, 23]) cube([82, 32, 3]);
        translate([-50, 0, 12 + 6.25]) de9();
        translate([30, 0, 30]) 
            rotate([180, 90, 180]) 
            linear_extrude(height = 20)
            hull(){
                circle(r = 2);
                translate([25, 0, 0]) circle(r = 2); 
            };
    }
    translate([-43 + 5, 5.7, 0]) cylinder(4, r = 1.9);
    translate([-43 + 5  , -5.7, 0]) cylinder(4, r = 1.9);
    translate([-43 + 52, 5.7, 0]) cylinder(4, r = 1.9);
    translate([-43 + 52, -5.7, 0]) cylinder(4, r = 1.9);
    translate([-43 + 5, 5.7, 0]) cylinder(5.5, r = .8);
    translate([-43 + 5  , -5.7, 0]) cylinder(5.5, r = .8);
    translate([-43 + 52, 5.7, 0]) cylinder(5.5, r = .8);
    translate([-43 + 52, -5.7, 0]) cylinder(5.5, r = .8);
}

module top () {
    difference() {
        union() {
            translate([0, 0, 25]) box(84, 34, 2);
            translate([-41 + .1, -16 + .1, 23]) cube([82 - .2, 32 - .2, 2]);
            translate([0, 4, 11]) cylinder(h = 14, r = 2.5);
            translate([10, 0, 18]) cylinder(h = 5, r = 2.5);
            translate([10, 0, 17]) cylinder(h = 6, r = 1.3);
            translate([27.8, 0, 18]) cylinder(h = 5, r = 2.5);
            translate([27.8, 0, 17]) cylinder(h = 5, r = 1.3);
        }
        translate([-40.5, -17, 22]) cube([2, 34 , 3]);
        translate([0, 4, 10]) cylinder(h = 18, r = 1.5);
        translate([18.9, 0, 10]) cylinder(h = 18, r = 2.0);
    }
    difference() {
        union() {
            translate([37, -2 + .1, 5]) cube([6,  4- .2, 20]);
            translate([35, -10.5 + .1, 9]) cube([3.9,  21- .2, 16]);
        }
        translate([37, 0, 5]) rotate([0, 90, 0]) cylinder(r=2, h=14, center=true);
    };
}

// bottom();

top();