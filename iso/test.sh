#!/bin/sh
# Boot the ISO in a virtual machine and save a picture of the screen
set -eu
mkdir -p boot shots
bsdtar -xf dinder-os.iso -C boot live
kernel=$(ls boot/live/vmlinuz* | head -1)
initrd=$(ls boot/live/initrd* | head -1)
(sleep 150; echo "screendump screen.ppm"; sleep 5; echo quit) | qemu-system-x86_64 \
  -enable-kvm -m 3072 -smp 2 -vga std -display none -monitor stdio \
  -kernel "$kernel" -initrd "$initrd" -append "boot=live components quiet timezone=Europe/Istanbul" -cdrom dinder-os.iso
convert screen.ppm shots/screen.png
