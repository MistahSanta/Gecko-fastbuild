#!/bin/bash
set -e # Exit immediately if a command fails

# Build LLVM 13
if [ ! -d "/usr/local/llvm" ]; then
    echo "--- Building LLVM 13 ---"
    sudo mkdir -p /usr/local/llvm
    sudo chown -R $(whoami) /usr/local/llvm

    cd /home/vscode
    
    git clone --depth 1 git://sourceware.org/git/binutils-gdb.git binutils
    git clone https://github.com/llvm/llvm-project.git
    cd llvm-project && git checkout release/13.x
    mkdir build && cd build
    cmake -G "Unix Makefiles" ../llvm \
       -DCMAKE_BUILD_TYPE=Release \
       -DLLVM_ENABLE_PROJECTS="clang;lld;compiler-rt" \
       -DCMAKE_INSTALL_PREFIX=/usr/local/llvm \
       -DLLVM_BINUTILS_INCDIR=/home/vscode/binutils/include/
    make -j$(nproc)
    make install
    cd /home/vscode && rm -rf llvm-project binutils
else
    echo "--- LLVM 13 already built, skipping ---"
fi

# Install Gecko
if [ ! -d "$HOME/Gecko" ]; then
    echo "--- Installing Gecko ---"
    cd ~
    git clone https://github.com/WUSTL-CSPL/Gecko.git
    cd Gecko/SVF && ./build.sh
    cd ../checkpoint_restore && make clean && make
    sudo setcap cap_sys_admin+eip ./criu/criu
else
    echo "--- Gecko already installed, skipping ---"
fi

# Build ArduPilot
if [ ! -d "$HOME/ardupilot_recovery" ]; then
    echo "--- Building ArduPilot ---"
    cd ~
    git clone https://github.com/a01ixxx/ardupilot_recovery.git
    cd ~/ardupilot_recovery
    ./waf configure --board sitl
    ./waf copter
else
    echo "--- ArduPilot already built, skipping ---"
    # Even if folder exists, ensure we are up to date
    cd ~/ardupilot_recovery && ./waf copter
fi

echo "--- Setup complete! ---"