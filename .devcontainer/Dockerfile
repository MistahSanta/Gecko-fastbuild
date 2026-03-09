# Install Ubuntu 20.04 since Gecko depends on the version to run smoothly
FROM mcr.microsoft.com/devcontainers/base:focal

# Prevent interactive prompts for timezone/keyboard config that can happen from 
# install dependencies
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies for Gecko
RUN apt-get update && apt-get install -y --no-install-recommends \
    cmake build-essential make texinfo bison flex ninja-build \
    git gitk git-gui ncurses-dev texlive-full binutils-dev \
    python3-networkx python3-matplotlib python3-pygraphviz \
    python3-serial python3-pip python3-distutils python-is-python3 \
    tmux curl python3 zlib1g-dev libedit-dev libncurses5-dev \
    libxml2-dev libssl-dev libtool-bin libexpat1-dev libjsoncpp-dev \
    libtinfo5 libprotobuf-dev libprotobuf-c-dev protobuf-c-compiler \
    protobuf-compiler python3-protobuf libnl-3-dev libcap-dev \
    uuid-dev libbsd-dev libnftables-dev libnet1-dev gnutls-dev \
    libdrm-dev pkg-config python3-dev python3-setuptools \
    python3-scipy python3-opencv python3-numpy python3-pyparsing \
    python3-empy libtool libxslt1-dev xterm lcov gcovr \
    python3-wxgtk4.0 libftdi-dev genromfs libc6-i386 \
    && apt-get clean && rm -rf /var/lib/apt/lists/* 

# Install dependencies for python
RUN pip3 install --no-cache-dir \
    community pydot opencv-python future lxml pymavlink MAVProxy pexpect

