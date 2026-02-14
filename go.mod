#!/bin/bash
# ============================================================
#   LCP Cooling Monitor - Cross-compile for Windows
#   Run this from Linux/Mac to produce a Windows .exe
# ============================================================

set -e

echo "============================================================"
echo "  LCP Cooling Monitor - Cross-compiling for Windows..."
echo "============================================================"
echo ""

# Check Go
if ! command -v go &> /dev/null; then
    echo "ERROR: Go is not installed. Install from https://go.dev/dl/"
    exit 1
fi

echo "[1/4] Go found: $(go version)"
echo ""

echo "[2/4] Downloading dependencies..."
go mod tidy
echo ""

echo "[3/4] Creating dist folder..."
mkdir -p dist
echo ""

echo "[4/4] Building LCP_Monitor.exe for Windows amd64..."
GOOS=windows GOARCH=amd64 CGO_ENABLED=0 go build -ldflags="-s -w" -o dist/LCP_Monitor.exe .

cp config.ini dist/config.ini

echo ""
echo "============================================================"
echo "  BUILD SUCCESSFUL!"
echo "============================================================"
echo ""
echo "  Output: dist/LCP_Monitor.exe + dist/config.ini"
echo "  Copy the dist/ folder to your Windows Server 2008 R2."
echo ""
