@echo off
setlocal

cmake -H. -B_build -DCMAKE_BUILD_TYPE=Release
cmake --build _build --config Release
cd _build
cpack -G WIX -C Release
