#!/bin/bash
set -e

# ===================================
# Setup Server Automation Script
# ===================================
# Environment:
#   - Timezone: Asia/Jakarta
#   - Update & Upgrade
#   - Install: git, curl, zip, python3, python3-pip
#   - Install: Docker
# ===================================

echo "[1/5] Set timezone to Asia/Jakarta..."
sudo timedatectl set-timezone Asia/Jakarta

echo "[2/5] Update & upgrade packages..."
sudo apt update -y && sudo apt upgrade -y

echo "[3/5] Install basic tools (git, curl, zip, python3, pip)..."
sudo apt install -y git curl zip python3 python3-pip

echo "[4/5] Install Docker..."
# Remove old versions if any
sudo apt remove -y docker docker-engine docker.io containerd runc || true

# Install dependencies
sudo apt install -y ca-certificates gnupg lsb-release apt-transport-https software-properties-common

# Add Docker’s official GPG key
sudo mkdir -m 0755 -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# Add Docker repository
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Update package index and install Docker
sudo apt update -y
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Enable and start Docker
sudo systemctl enable docker
sudo systemctl start docker

echo "[5/5] Verify Docker installation..."
docker --version

echo "==================================="
echo "✅ Server setup complete!"
echo "Timezone: $(timedatectl show -p Timezone --value)"
echo "Python: $(python3 --version)"
echo "Pip: $(pip3 --version)"
echo "Git: $(git --version)"
echo "Docker: $(docker --version)"
echo "==================================="
