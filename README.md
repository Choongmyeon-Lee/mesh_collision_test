# Mountain Mesh Collision Test

Simple test project to verify mesh collision physics.

## What This Tests

- Whether the `mountain.obj` mesh has proper collision detection
- If objects can land ON the mesh surface vs falling THROUGH it
- Validates mesh quality independent of ROS2 navigation system

## Files

```
mesh_collision_test/
├── models/
│   └── mountain.obj          # High-detail mesh (500k triangles)
├── worlds/
│   └── test_collision.sdf    # Gazebo world with mesh + spheres
├── run_test.sh               # Quick test launcher
└── README.md                 # This file
```

## How to Run

### Quick Test
```bash
cd ~/workspace/mesh_collision_test
./run_test.sh
```

### Manual Launch
```bash
ign gazebo ~/workspace/mesh_collision_test/worlds/test_collision.sdf
```

## What to Observe

The test drops 3 colored spheres from 10m height:
- **Red sphere** at (10, -1, 10)
- **Green sphere** at (0, 0, 10)
- **Blue sphere** at (-10, 5, 10)

### Expected Behavior
✓ Spheres should land and rest ON the mesh surface
✓ Spheres should bounce/roll naturally
✓ No penetration into the mesh

### Problem Indicators
✗ Spheres fall through the mesh
✗ Spheres get stuck inside the mesh
✗ Erratic physics behavior

## Mesh Info

- Triangles: 499,999
- Vertices: 250,824
- Format: Wavefront OBJ
- Ground level: Z ≈ -1.95m
- Size: 38 MB

## Next Steps

If collision works here but not in mesh_navigation:
→ Problem is in the navigation system integration, not the mesh

If collision fails here:
→ Need to fix mesh generation or Gazebo settings
