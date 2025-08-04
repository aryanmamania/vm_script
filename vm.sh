#!/bin/bash

# Exit on error
set -e

echo "Updating package list..."
sudo apt update

echo "Installing required packages..."
sudo apt install -y qemu-kvm libvirt-daemon-system libvirt-clients bridge-utils virt-manager virtinst libosinfo-bin

echo "Enabling and starting libvirtd service..."
sudo systemctl enable --now libvirtd

echo "Adding current user ($USER) to libvirt and kvm groups..."
sudo usermod -aG libvirt "$USER"
sudo usermod -aG kvm "$USER"

echo "Fixing permissions for /dev/kvm..."
sudo chown root:kvm /dev/kvm
sudo chmod 660 /dev/kvm

echo "Restarting libvirtd to apply group changes..."
sudo systemctl restart libvirtd

echo "You must log out and back in (or reboot) for group changes to take effect."

echo "✅ KVM setup complete. You can now use virt-manager without sudo."
