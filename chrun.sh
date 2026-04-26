#!/bin/sh

ROOT="$1"
shift 1

bindmnt(){
	mount --rbind "/$1" "${ROOT}/$1"
	mount --make-rslave "${ROOT}/$1" 
}

unbind(){
	umount -l "${ROOT}/$1"
}

__fatal(){
	echo "Fatal error: $*"  >&2
	exit
}

# Safety checks
test -n "${ROOT}" || __fatal "Root parameter missing" 
test -d "${ROOT}" || __fatal "Root ${ROOT} is not a directory"

test "$(id -u)" = "0" || __fatal "You must run chrun as root"


# Preparation
bindmnt proc
bindmnt sys
bindmnt dev

chroot "${ROOT}" "$@"

# Cleanup
unbind dev
unbind sys
unbind proc

mount | grep "${ROOT}" 
