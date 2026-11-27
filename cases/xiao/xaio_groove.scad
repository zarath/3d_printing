$fn=50;


module  box(x, y, z) {
    translate([(-(x - 2) / 2), (-(y - 2) / 2),0])
    minkowski(){
        cube([x - 2, y - 2, z - 1]);
        cylinder(r=2,h=1);
    };
}

translate([0, 0, 1.75]) cube([12, 24.5, 3.3], center=true);
difference() {
    box(21, 24.5, 14);
    translate([0, 0, 1.5]) box(18 ,21.5, 14);
    translate([10, 0, 13.0]) rotate([90, 0, 0]) cylinder(h = 18, r = .5, center=true);
    translate([-10, 0, 13.0]) rotate([90, 0, 0]) cylinder(h = 18, r = .5, center=true);
    translate([0, 11.75, 13.0]) rotate([0, 90, 0]) cylinder(h = 14.5, r = .5, center=true);
    translate([0, -11.75, 13.0]) rotate([0, 90, 0]) cylinder(h = 14.5, r = .5, center=true);
    translate([0, 12.25, 6.75]) rotate([90, 0, 0]) 
    hull(){
        translate([-3, 0, 0]) cylinder(h=3, r = 1.75,center=true);
        translate([3, 0, 0]) cylinder(h=3, r = 1.75,center=true);
    };
    translate([0, -12.25, 8.40]) cube([10.2, 3, 5.4], center=true);
    translate([0, -12.25, 9.40]) cube([5, 5, 7.4], center=true);
}

// difference() {
//     union() {
//         box(21, 24.5, 1.5);
//         box(17.6 ,21.1, 3);
//         translate([9.6, 0, 2.5]) rotate([90, 0, 0]) cylinder(h = 18, r = .5, center=true);   
//         translate([-9.6, 0, 2.5]) rotate([90, 0, 0]) cylinder(h = 18, r = .5, center=true);   
//         translate([0, 11.35, 2.5]) rotate([0, 90, 0]) cylinder(h = 6, r = .5, center=true);
//         translate([0, -11.35, 2.5]) rotate([0, 90, 0]) cylinder(h = 6, r = .5, center=true);
//     }
//     translate([0,0,4]) rotate([0,180,90]) linear_extrude(5) text("I2C", font = "Liberation Sans", halign="center", valign="center");
// }

