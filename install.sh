#!/usr/bin/env bash
set -e

echo "Configuring Nix..."

sudo mkdir -p /etc/nix

echo "experimental-features = nix-command flakes" | \
sudo tee /etc/nix/nix.conf

echo "Downloading DAWO-Home..."

mkdir -p ~/dawo-home-install
cd ~/dawo-home-install

git clone https://github.com/bitterkoekje/dawo-home.git .

echo "Generating hardware configuration..."

sudo nixos-generate-config

echo "Merging hardware configuration..."

sudo cp /etc/nixos/hardware-configuration.nix \
hardware-configuration.nix

echo ""
echo "Hardware configuration generated."
echo "DAWO-Home repository downloaded."
echo ""
echo "Next step:"
echo "sudo nixos-rebuild switch --flake .#default"
