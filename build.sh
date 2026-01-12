#!/bin/bash
#
# Build script for OBJParser (library)
# Usage: ./build.sh [clean|build|rebuild]
#   clean   - Remove build directory
#   build   - Configure and build (default)
#   rebuild - Clean then build
#

set -e

BUILD_DIR="build"
CONFIG="${CONFIG:-Release}"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

ACTION="${1:-build}"

echo -e "${YELLOW}============================================${NC}"
echo -e "${YELLOW}OBJParser - Linux Build${NC}"
echo -e "${YELLOW}============================================${NC}"
echo "Action: $ACTION"
echo "Build Dir: $BUILD_DIR"
echo "Config: $CONFIG"
echo ""

do_clean() {
    echo -e "${YELLOW}[CLEAN] Removing $BUILD_DIR...${NC}"
    if [ -d "$BUILD_DIR" ]; then
        rm -rf "$BUILD_DIR"
        echo -e "${GREEN}✓ Build directory removed${NC}"
    else
        echo "Nothing to clean."
    fi
    echo ""
}

do_build() {
    echo -e "${YELLOW}[BUILD] Configuring with CMake...${NC}"
    
    mkdir -p "$BUILD_DIR"
    
    cmake -S . -B "$BUILD_DIR" \
        -DCMAKE_BUILD_TYPE="$CONFIG" \
        -G Ninja
    
    echo -e "${YELLOW}[BUILD] Compiling...${NC}"
    cmake --build "$BUILD_DIR" --config "$CONFIG" --parallel "$(nproc)"
    
    echo -e "${GREEN}✓ Build successful${NC}"
    echo ""
}

# Process action
case "$ACTION" in
    clean)
        do_clean
        ;;
    build)
        do_build
        ;;
    rebuild)
        do_clean
        do_build
        ;;
    *)
        echo -e "${RED}ERROR: Unknown action \"$ACTION\"${NC}"
        echo "Usage: ./build.sh [clean|build|rebuild]"
        exit 1
        ;;
esac

echo -e "${GREEN}============================================${NC}"
echo -e "${GREEN}Done${NC}"
echo -e "${GREEN}============================================${NC}"
