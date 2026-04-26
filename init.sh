#!/bin/sh

# Fixing pacman checkspace issues on chroot
sed -i 's/^CheckSpace/#CheckSpace/' /etc/pacman.conf

echo "Initializing keyring"
pacman-key --init
pacman-key --populate archlinux

echo "Installing base packages"
pacman -Sy --needed base base-devel
