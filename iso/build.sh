#!/bin/sh
# Runs inside a privileged Debian container
set -eu
apt-get update
apt-get install -y live-build
mkdir -p /tmp/build && cd /tmp/build
lb config --distribution trixie --binary-images iso-hybrid --debian-installer none \
  --bootappend-live "boot=live components quiet timezone=Europe/Istanbul"
cp /src/iso/package-lists/* config/package-lists/
cp -a /src/iso/includes.chroot/. config/includes.chroot/
mkdir -p config/includes.chroot/opt/dinder
cp /src/web/index.html config/includes.chroot/opt/dinder/
lb build
cp ./*.iso /src/dinder-os.iso
