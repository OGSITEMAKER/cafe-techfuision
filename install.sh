#!/bin/bash

echo "╔══════════════════════════════════════════╗"
echo "║    Cafe TechFuision - Installer        ║"
echo "╚══════════════════════════════════════════╝"
echo ""

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Try Bun first (faster)
if command_exists bun; then
    echo "[✓] Bun found. Installing dependencies with Bun..."
    bun install
    if [ $? -eq 0 ]; then
        echo ""
        echo "╔══════════════════════════════════════════╗"
        echo "║  Installation Complete!                  ║"
        echo "║                                          ║"
        echo "║  Next step:  bun run dev                 ║"
        echo "╚══════════════════════════════════════════╝"
        exit 0
    else
        echo "[✗] Bun install failed. Falling back to npm..."
    fi
fi

# Fallback to npm
if command_exists npm; then
    echo "[✓] npm found. Installing dependencies with npm..."
    npm install
    if [ $? -eq 0 ]; then
        echo ""
        echo "╔══════════════════════════════════════════╗"
        echo "║  Installation Complete!                  ║"
        echo "║                                          ║"
        echo "║  Next step:  npm run dev                 ║"
        echo "╚══════════════════════════════════════════╝"
        exit 0
    else
        echo "[✗] npm install failed."
        exit 1
    fi
fi

echo "[✗] Neither Bun nor npm was found on your system."
echo ""
echo "Please install one of the following:"
echo "  • Bun   : https://bun.sh/docs/installation"
echo "  • Node.js (includes npm): https://nodejs.org/"
exit 1

