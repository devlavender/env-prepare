#!/bin/sh

#BASEURL="https://geo.mirror.pkgbuild.com/iso/latest/"
BASEURL="http://mirrors.ic.unicamp.br/archlinux/iso/latest/"

BUILD="build"
PRJDIR="$(pwd)"
ROOT="${PRJDIR}/${BUILD}/root.x86_64"
TARBALL="archlinux-bootstrap-x86_64.tar.zst"
IMGURL="${BASEURL}/${TARBALL}"
CHRUN="${PRJDIR}/chrun.sh"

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

copy_root(){
	${ASROOT} cp "$1" "${ROOT}/$2"
}

install_root(){
	${ASROOT} install "$1" "${ROOT}/$2"
}

fetch_if_missing(){
	test -f "${TARBALL}.sig" || curl -LO "${IMGURL}.sig"
	( test -f "${TARBALL}" && \
	       	echo "Checking cached file ${TARBALL}" && \
		gpg --verify "${TARBALL}.sig" ) || {
		echo "Downloading file ${TARBALL}..."; \
		curl -LO "${IMGURL}"; } 

	( gpg --verify "${TARBALL}.sig" && echo "Signature okay" ) || \
		echo "Signature check failed"
}

ASROOT="$(detect_priv_escalation_tool)"

gpg --recv-keys 0x9741E8AC

mkdir -p "${BUILD}"
cd "${BUILD}" &&

fetch_if_missing || exit 1
"${ASROOT}" tar -xf "${TARBALL}" || exit 1

cd "${PRJDIR}"

copy_root mirrorlist /etc/pacman.d
copy_root /etc/resolv.conf /etc/

install_root init.sh /

"${ASROOT}" "${CHRUN}" "${ROOT}" /init.sh
