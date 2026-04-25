#!/bin/sh

ROOT="$1"
shift 1

bindmnt(){
	mount --bind "/$1" "${ROOT}/$1"
}

unbind(){
	umount "${ROOT}/$1"
}

# Preparation
bindmnt dev
bindmnt proc
bindmnt sys

chroot "${ROOT}" "$@"

# Cleanup
unbind dev
unbind proc
unbind sys
