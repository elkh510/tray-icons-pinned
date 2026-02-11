#!/bin/bash

# Build script for Tray Icons: Pinned GNOME Shell Extension

UUID="tray-icons-pinned@elkh510.github.io"
EXTENSION_DIR="$HOME/.local/share/gnome-shell/extensions/$UUID"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${YELLOW}Building Tray Icons: Pinned...${NC}"

# Compile schemas
echo "Compiling schemas..."
glib-compile-schemas "$SCRIPT_DIR/schemas/"
if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to compile schemas${NC}"
    exit 1
fi
echo -e "${GREEN}Schemas compiled successfully${NC}"

# Create ZIP for upload
create_zip() {
    echo "Creating ZIP archive..."
    cd "$SCRIPT_DIR"
    
    ZIP_NAME="${UUID}.zip"
    
    # Remove old zip if exists
    rm -f "$ZIP_NAME"
    
    # Create zip with required files
    zip -r "$ZIP_NAME" \
        metadata.json \
        extension.js \
        prefs.js \
        stylesheet.css \
        TrayIndicator.js \
        AppManager.js \
        schemas/ \
        preferences/ \
        -x "*.git*" \
        -x "*.zip" \
        -x "build.sh" \
        -x "README.md" \
        -x "LICENSE" \
        -x "screenshot.png"
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}ZIP created: $ZIP_NAME${NC}"
        echo -e "${YELLOW}Upload this file to https://extensions.gnome.org/upload/${NC}"
    else
        echo -e "${RED}Failed to create ZIP${NC}"
        exit 1
    fi
}

# Install locally
install_local() {
    echo "Installing extension locally..."
    
    # Create extension directory
    mkdir -p "$EXTENSION_DIR"
    
    # Copy files
    cp -r "$SCRIPT_DIR"/* "$EXTENSION_DIR/"
    rm -f "$EXTENSION_DIR/build.sh"
    rm -f "$EXTENSION_DIR/README.md"
    rm -f "$EXTENSION_DIR/LICENSE"
    rm -f "$EXTENSION_DIR"/*.zip
    
    echo -e "${GREEN}Extension installed to: $EXTENSION_DIR${NC}"
    echo -e "${YELLOW}Restart GNOME Shell (Alt+F2, type 'r', press Enter) or log out/in${NC}"
    echo -e "${YELLOW}Then enable: gnome-extensions enable $UUID${NC}"
}

# Main
case "${1:-}" in
    install)
        install_local
        ;;
    zip)
        create_zip
        ;;
    *)
        create_zip
        ;;
esac
