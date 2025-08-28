rmdir /s /q build
cmake -S . -B build -G Ninja
cd build
cmake --build .