#!/usr/bin/env bash
set -euo pipefail

cmake -H. -B_build -DCMAKE_BUILD_TYPE=Release
cmake --build _build
cd _build

cpack -G DEB || true
cpack -G RPM || true
cpack -G TGZ
cpack -G ZIP

if [[ "$(uname)" == "Darwin" ]]; then
  cpack -G DragNDrop
fi
