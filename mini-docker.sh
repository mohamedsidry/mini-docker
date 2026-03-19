#!/bin/bash

set -e

DIR="mini-box"
MIRROR="http://deb.debian.org/debian/"

case "$1" in

build)
    echo "[+] Building root filesystem..."
    sudo debootstrap --variant=minbase sid "$DIR" "$MIRROR"
    echo "[+] Build complete."
    ;;

run)
    echo "[+] Starting container..."

    sudo unshare --pid --mount --uts --ipc --net --fork bash -c "
        set -e

        echo '[+] Setting hostname...'
        hostname container

        echo '[+] Mounting proc...'
        mount -t proc proc /proc

        echo '[+] Preparing rootfs mounts...'
        mount --bind $DIR $DIR

        echo '[+] Mounting dev...'
        mount --bind /dev $DIR/dev
        mount --bind /dev/pts $DIR/dev/pts

        echo '[+] Entering container...'
        chroot $DIR /bin/bash -c '
            mount -t proc proc /proc
            echo \"[+] Inside container\"
            exec /bin/bash
        '
    "
    ;;

clean)
    echo "[+] Cleaning mounts..."

    sudo umount -l $DIR/proc 2>/dev/null || true
    sudo umount -l $DIR/sys 2>/dev/null || true
    sudo umount -l $DIR/dev/pts 2>/dev/null || true
    sudo umount -l $DIR/dev 2>/dev/null || true

    echo "[+] Cleanup done."
    ;;

destroy)
    echo "[+] Destroying container rootfs..."
    sudo rm -rf "$DIR"
    echo "[+] Removed."
    ;;

*)
    echo "Usage:"
    echo "  $0 build    # create rootfs"
    echo "  $0 run      # start container"
    echo "  $0 clean    # unmount leftovers"
    echo "  $0 destroy  # delete rootfs"
    ;;
esac