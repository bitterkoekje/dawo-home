#!/usr/bin/env bash
set -e

echo "Enabling flakes..."

sudo mkdir -p /etc/nix

echo 'experimental-features = nix-command flakes' | \
sudo tee /etc/nix/nix.conf

echo "Installing DAWO-Home..."

sudo nixos-rebuild switch \
  --extra-experimental-features "nix-command flakes" \
  --flake github:bitterkoekje/dawo-home#default

echo ""
echo "DAWO-Home installed successfully."
echo "Please reboot."
