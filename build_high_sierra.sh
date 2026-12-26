#!/usr/bin/env bash
set -e
cmake -B build -GNinja \
  -DUSE_QT6=OFF \
  -DCMAKE_C_COMPILER=clang-mp-16 \
  -DCMAKE_CXX_COMPILER=clang++-mp-16 \
  -DCMAKE_OSX_DEPLOYMENT_TARGET=10.13 \
  -DCMAKE_CXX_FLAGS="-D_LIBCPP_DISABLE_AVAILABILITY" \
  -DCMAKE_EXE_LINKER_FLAGS="-L/opt/local/lib -L/opt/local/libexec/llvm-16/lib/libc++ -Wl,-rpath,/opt/local/libexec/llvm-16/lib/libc++" \
  -DCMAKE_PREFIX_PATH=/opt/local/libexec/qt5
cmake --build build
