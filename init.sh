#!/bin/sh

echo "Initializing keyring"
pacman-key --init
pacman-key --populate archlinux

echo "Installing base packages"
pacman -Sy base base-devel
