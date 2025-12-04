FROM ubuntu:24.04

# Avoid interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install build dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    uuid-dev \
    unzip \
    git \
    python3 \
    python3-dev \
    python3-pip \
    python3-venv \
    && rm -rf /var/lib/apt/lists/*

# Download and build premake5 from source
WORKDIR /tmp
RUN curl -L -o premake-src.zip https://github.com/premake/premake-core/releases/download/v5.0.0-beta7/premake-5.0.0-beta7-src.zip \
    && unzip premake-src.zip \
    && cd build/gmake.unix \
    && make config=release \
    && cp ../../bin/release/premake5 /usr/local/bin/ \
    && rm -rf /tmp/premake*


WORKDIR /xatlas
