#!/bin/sh

# Fixing pacman checkspace issues on chroot
sed -i 's/^CheckSpace/#CheckSpace/' /etc/pacman.conf
sed -i 's/^#en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/' /etc/locale.gen

echo "Initializing locale"
locale-gen

echo "Initializing keyring"
pacman-key --init
pacman-key --populate archlinux

echo "Installing base packages"
pacman -Sy --needed base base-devel man-db vim git
