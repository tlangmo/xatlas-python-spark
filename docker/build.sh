#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
IMAGE_NAME="xatlas-python-builder"

# Build the Docker image if it doesn't exist
if ! docker image inspect "$IMAGE_NAME" &>/dev/null; then
    echo "Building Docker image..."
    docker build -t "$IMAGE_NAME" "$SCRIPT_DIR"
fi

# Run the build inside the container with volume mount
docker run --rm  \
    -v "$PROJECT_DIR:/xatlas-python" \
    -w /xatlas-python \
    -it "$IMAGE_NAME" \
    pip3 wheel .

