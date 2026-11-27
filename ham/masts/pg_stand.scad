$fn = 100; // Set the number of facets for smoothness

module cone_with_hole(diameter, height, hole_diameter) {
    difference() {
        union(){
            cylinder(d=diameter, h=5);
            translate([0,0, 5])cylinder(d1=diameter, d2=hole_diameter + 4, h=height);
        }
        translate([0, 0, -1]) // Move the hole down slightly to ensure it cuts through the base
            cylinder(d = hole_diameter, h = height + 2 + 5);
    }
}

// Parameters
cone_diameter = 120; // 12 cm diameter
cone_height = 30; // Adjust the height as needed
hole_diameter = 15; // 15 mm diameter hole

// Create the cone with the specified parameters
cone_with_hole(cone_diameter, cone_height, hole_diameter);