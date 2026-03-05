# Install Ubuntu 20.04 since Gecko depends on the version to run smoothly
FROM mcr.microsoft.com/devcontainers/base:focal

# Install dependencies for Gecko
RUN apt-get update && apt-get install -y cmake build-essential \
make texinfo bison flex ninja-build git gitk git-gui ncurses-dev \
texlive-full binutils-dev python3-networkx python3-matplotlib \
python3-pygraphviz python3-serial python3-pip python3-distutils \
python-is-python3 tmux curl python3 zlib1g-dev libedit-dev libncurses5-dev \
libxml2-dev libssl-dev libtool-bin libexpat1-dev libjsoncpp-dev libtinfo5 \
libprotobuf-dev libprotobuf-c-dev protobuf-c-compiler protobuf-compiler python3-protobuf \
libnl-3-dev libcap-dev uuid-dev libbsd-dev libnftables-dev libnet1-dev  gnutls-dev libdrm-dev \
pkg-config \
&& rm -rf /var/lib/apt/lists/* 


# Install dependencies for python
RUN pip3 install --no-cache-dir \
    community \
    pydot \
    opencv-python

# Install LLVM since Gecko depends on that environment 
# Clone binutils for the gold plugin headers
RUN cd /home/vscode && \
    git clone --depth 1 git://sourceware.org/git/binutils-gdb.git binutils

# Clone and Build LLVM 13
# We use /usr/local/llvm as the install prefix to keep things clean
RUN cd /home/vscode && \
    git clone https://github.com/llvm/llvm-project.git && \
    cd llvm-project && \
    git checkout release/13.x && \
    mkdir build && cd build && \
    cmake -G "Unix Makefiles" ../llvm \
       -DCMAKE_BUILD_TYPE=Release \
       -DLLVM_ENABLE_PROJECTS="clang;lld;compiler-rt" \
       -DCMAKE_INSTALL_PREFIX=/usr/local/llvm \
       -DLLVM_BINUTILS_INCDIR=/home/vscode/binutils/include/ && \
    make -j$(nproc) && \
    make install

# Set Environment Variables for LLVM
ENV LLVM_DIR=/usr/local/llvm
ENV LT_LLVM_INSTALL_DIR=/usr/local/llvm
ENV PATH="${LLVM_DIR}/bin:${PATH}"

# Install Gecko 
RUN cd ~ && \
    git clone https://github.com/WUSTL-CSPL/Gecko.git && \
    cd ~/Gecko/SVF && ./build.sh && \
    cd ~/Gecko/checkpoint_restore && make clean && make && \
    setcap cap_sys_admin+eip ~/Gecko/checkpoint_restore/criu/criu

# ArduPilot is outdated and depends on python2... Trick ArduPilot
# to use Python3 b/c Ubuntu 20.04 completely transition to Python3
RUN apt-get update && sudo apt-get install -y \
    python3-dev python3-setuptools python3-matplotlib python3-serial \
    python3-scipy python3-opencv python3-numpy python3-pyparsing \
    python3-empy libtool libtool-bin libxml2-dev libxslt1-dev \
    xterm lcov gcovr python3-wxgtk4.0 libncurses5-dev \
    libftdi-dev genromfs libc6-i386

RUN pip3 install future lxml pymavlink MAVProxy pexpect

# Build ArduPilot Versions 
RUN cd ~ && \
    # git clone https://github.com/a01ixxx/ardupilot_redcaps.git && \
    git clone https://github.com/a01ixxx/ardupilot_recovery.git && \
    cd ~/ardupilot_recovery && \
    ./Tools/environment_install/install-prereqs-ubuntu.sh -y && \
    pip3 install MAVProxy wxPython community pydot opencv-python && \
    ./waf configure --board sitl && \
    ./waf copter

# Set Environment Variables 
ENV LLVM_DIR=/usr/local/llvm
ENV LT_LLVM_INSTALL_DIR=/usr/local/llvm
ENV PATH="/usr/local/llvm/bin:/root/.local/bin:${PATH}"

