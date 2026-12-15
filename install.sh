#!/usr/bin/env bash
set -e

REPO_URL="https://dlsldlsd.github.io/nemor"
BIN_URL="$REPO_URL/nemor_full.bin"
BIN="/tmp/nemor_full.bin"

PORT="${1:-/dev/ttyACM0}"
if [ ! -e "$PORT" ]; then
  echo "Port $PORT not found. Available:"
  ls /dev/ttyACM* /dev/ttyUSB* 2>/dev/null || echo "  (none)"
  exit 1
fi

if ! command -v esptool >/dev/null 2>&1 && ! command -v esptool.py >/dev/null 2>&1; then
  echo "Installing esptool via pipx..."
  sudo apt install -y pipx >/dev/null
  pipx install esptool
  export PATH="$HOME/.local/bin:$PATH"
fi

echo "Downloading NEMOR..."
curl -fsSL "$BIN_URL" -o "$BIN"
echo "Downloaded: $(stat -c%s "$BIN") bytes"

echo "Flashing $PORT..."
esptool --port "$PORT" write_flash 0x0 "$BIN"

echo "Done! NEMOR 0.1 (beta) installed."
