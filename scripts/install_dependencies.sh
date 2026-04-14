#!/bin/bash

set -e

echo "============================================"
echo "VIO UAV Project - Dependencies Installation"
echo "============================================"

# Update system
echo "[1/5] Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Install core dependencies
echo "[2/5] Installing core dependencies..."
sudo apt install -y \
  build-essential cmake git pkg-config \
  libopencv-dev python3-opencv \
  libeigen3-dev libboost-all-dev \
  libyaml-cpp-dev libgtest-dev

# Install ROS 2 tools
echo "[3/5] Installing ROS 2 tools..."
sudo apt install -y \
  ros-humble-cv-bridge \
  ros-humble-image-transport \
  ros-humble-sensor-msgs \
  ros-humble-geometry-msgs \
  ros-humble-tf2-ros \
  ros-humble-tf2-geometry-msgs \
  ros-humble-nav-msgs \
  ros-humble-visualization-msgs \
  ros-humble-rclcpp \
  ros-humble-rclpy

# Install Python packages
echo "[4/5] Installing Python packages..."
python3 -m pip install --upgrade pip
python3 -m pip install numpy scipy matplotlib pyyaml opencv-python pandas

# Clone OpenVINS
echo "[5/5] Setting up OpenVINS library..."
if [ ! -d "$HOME/vio-uav-project/ros2_ws/src/open_vins" ]; then
    cd $HOME/vio-uav-project/ros2_ws/src
    git clone https://github.com/rpng/open_vins.git
    echo "✓ OpenVINS cloned successfully"
else
    echo "✓ OpenVINS already exists"
fi

echo ""
echo "============================================"
echo "✓ Installation complete!"
echo "============================================"
echo ""
echo "Next steps:"
echo "1. cd ~/vio-uav-project/ros2_ws"
echo "2. colcon build"
echo "3. source install/setup.bash"
