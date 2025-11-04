#!/bin/bash
# Simple test to verify mesh collision

echo "======================================"
echo "Mountain Mesh Collision Test"
echo "======================================"
echo ""
echo "This test will:"
echo "1. Load the mountain.obj mesh"
echo "2. Drop 3 colored spheres from height 10m"
echo "   - Red sphere at (10, -1, 10)"
echo "   - Green sphere at (0, 0, 10)"
echo "   - Blue sphere at (-10, 5, 10)"
echo ""
echo "Watch if the spheres:"
echo "  ✓ Land ON the mesh surface"
echo "  ✗ Fall THROUGH the mesh"
echo ""
echo "Press Enter to start..."
read

ign gazebo ~/workspace/mesh_collision_test/worlds/test_collision.sdf -v 4
