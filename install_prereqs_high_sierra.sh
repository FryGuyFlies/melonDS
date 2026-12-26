#!/usr/bin/env bash
set -e

if ! command -v port >/dev/null 2>&1; then
  echo "Error: MacPorts ('port') is not installed or not in PATH."
  echo "Install MacPorts for macOS 10.13 High Sierra from https://macports.org first."
  exit 1
fi

echo "Updating MacPorts tree..."
sudo port selfupdate

echo "Installing melonDS build and runtime dependencies for macOS 10.13 High Sierra..."
sudo port install -N \
  cmake \
  ninja \
  pkgconfig \
  clang-16 \
  qt5-qtbase \
  qt5-qtmultimedia \
  qt5-qtsvg \
  libsdl2 \
  libarchive \
  zstd \
  faad2 \
  libenet \
  libslirp \
  libepoxy

echo "Prerequisites installed. Run ./build_high_sierra.sh to build melonDS."
