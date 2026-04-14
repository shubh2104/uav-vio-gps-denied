#!/bin/bash

set -e

echo "Building ROS 2 workspace..."
echo ""

cd ~/vio-uav-project/ros2_ws

echo "Source directory: $(pwd)/src"
echo ""

colcon build \
  --symlink-install \
  --cmake-args -DCMAKE_BUILD_TYPE=Release \
  --parallel-workers 4

echo ""
echo "✓ Build complete!"
echo ""
echo "Source the workspace with:"
echo "source ~/vio-uav-project/ros2_ws/install/setup.bash"
