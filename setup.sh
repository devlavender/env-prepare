#!/bin/sh

set -e

BUILD="build"
ROOT="$(pwd)/${BUILD}/root.x86_64"
TARBALL="archlinux-bootstrap-x86_64.tar.zst"
IMGURL="https://geo.mirror.pkgbuild.com/iso/latest/${TARBALL}"

detect_priv_escalation_tool(){
	if which doas 2>/dev/null 1>/dev/null; then
		which doas
	elif which sudo 2>/dev/null 1>/dev/null; then
		which sudo
	else
		echo "No priv escalation tool available (install doas or sudo)" >&2
		return 1
	fi
}

copy_entry(){
	cp "$1" "${ROOT}/$2"
}

install_entry(){
	install "$1" "${ROOT}/$2"
}

ASROOT="$(detect_priv_escalation_tool)"

mkdir -p "${ROOT}"
cd "${ROOT}"

curl -LO "${IMGURL}"
tar -xvsf "${TARBALL}"

cd ..

copy_root mirrorlist /etc/pacman.d
copy_root /etc/resolv.conf /etc/

install_root init.sh /

"${ASROOT}" chroot "${ROOT}" /init.sh
