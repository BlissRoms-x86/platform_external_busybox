#!/bin/bash
#
# build_busybox.sh - External build script for a static busybox binary.
# This script is called by the Android build system to work around the
# restriction on using 'make' directly in Android.mk files.
#

set -e

if [ "$#" -ne 2 ]; then
    echo "Usage: $0 <source_directory> <output_directory>"
    exit 1
fi

SRC_DIR=$1
OUT_DIR=$2

echo "BusyBox: Building static binary from ${SRC_DIR}..."
make -C "${SRC_DIR}" O="${OUT_DIR}" defconfig
sed -i 's/# CONFIG_STATIC is not set/CONFIG_STATIC=y/' "${OUT_DIR}/.config"
make -C "${SRC_DIR}" O="${OUT_DIR}" -j$(nproc)
make -C "${SRC_DIR}" O="${OUT_DIR}" install
echo "BusyBox: Static binary successfully built in ${OUT_DIR}/_install/bin/"