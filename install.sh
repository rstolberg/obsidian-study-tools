#!/bin/bash

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}Obsidian Study Tools - Installation${NC}\n"

# Determine install directory
DEFAULT_INSTALL_DIR="$HOME/bin"
echo -e "${YELLOW}Installation directory:${NC}"
read -p "Install to [$DEFAULT_INSTALL_DIR]: " INSTALL_DIR
INSTALL_DIR="${INSTALL_DIR:-$DEFAULT_INSTALL_DIR}"

# Create directory if it doesn't exist
mkdir -p "$INSTALL_DIR"

# Copy scripts
echo -e "\n${CYAN}Copying scripts to $INSTALL_DIR...${NC}"
cp bin/qtest "$INSTALL_DIR/"
cp bin/qtutor "$INSTALL_DIR/"
cp bin/qtest-interactive "$INSTALL_DIR/"
cp bin/qtutor-build-profile "$INSTALL_DIR/"

# Make executable
chmod +x "$INSTALL_DIR/qtest"
chmod +x "$INSTALL_DIR/qtutor"
chmod +x "$INSTALL_DIR/qtest-interactive"
chmod +x "$INSTALL_DIR/qtutor-build-profile"

echo -e "${GREEN}✓ Scripts installed${NC}"

# Check if directory is in PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo -e "\n${YELLOW}Warning: $INSTALL_DIR is not in your PATH${NC}"
    echo "Add this line to your ~/.bashrc or ~/.zshrc:"
    echo -e "${CYAN}export PATH=\"\$PATH:$INSTALL_DIR\"${NC}"
    echo ""
    read -p "Add to PATH now? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        SHELL_RC="$HOME/.bashrc"
        if [ -n "$ZSH_VERSION" ]; then
            SHELL_RC="$HOME/.zshrc"
        fi
        echo "export PATH=\"\$PATH:$INSTALL_DIR\"" >> "$SHELL_RC"
        echo -e "${GREEN}✓ Added to $SHELL_RC${NC}"
        echo -e "${YELLOW}Run 'source $SHELL_RC' or restart your terminal${NC}"
    fi
fi

# Check dependencies
echo -e "\n${CYAN}Checking dependencies...${NC}"

if ! command -v claude &> /dev/null; then
    echo -e "${YELLOW}⚠ Claude Code CLI not found${NC}"
    echo "  Install from: https://claude.com/claude-code"
else
    echo -e "${GREEN}✓ Claude Code CLI${NC}"
fi

if ! command -v pdftotext &> /dev/null; then
    echo -e "${YELLOW}⚠ pdftotext not found (optional for PDF extraction)${NC}"
    echo "  Install: sudo apt install poppler-utils (Ubuntu/Debian)"
    echo "           brew install poppler (macOS)"
else
    echo -e "${GREEN}✓ pdftotext${NC}"
fi

if ! command -v fzf &> /dev/null; then
    echo -e "${YELLOW}⚠ fzf not found (optional for qtest-interactive)${NC}"
    echo "  Install: sudo apt install fzf (Ubuntu/Debian)"
    echo "           brew install fzf (macOS)"
else
    echo -e "${GREEN}✓ fzf${NC}"
fi

echo -e "\n${CYAN}Configuration${NC}"
echo "Edit vault paths in the scripts to match your setup:"
echo "  VAULT_PATH=\"\$HOME/Documents/Main\""
echo "  SCHOOL_PATH=\"\$VAULT_PATH/School/Year 3\""
echo ""
echo "See README.md for usage examples"
echo -e "\n${GREEN}Installation complete!${NC}"
