#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

PORT="${1:-8090}"
VENDOR_DIR="vendor/three"
THREE_URL="https://cdn.jsdelivr.net/npm/three@0.169.0/build/three.module.js"
ORBIT_URL="https://cdn.jsdelivr.net/npm/three@0.169.0/examples/jsm/controls/OrbitControls.js"

echo "========================================================"
echo "  Cutie - Safe Local Launcher (localhost only: 127.0.0.1)"
echo "========================================================"

mkdir -p "$VENDOR_DIR"

if [[ ! -f "$VENDOR_DIR/three.module.js" ]]; then
  echo "Downloading Three.js 0.169.0 from jsDelivr (HTTPS)..."
  curl -fsSL "$THREE_URL" -o "$VENDOR_DIR/three.module.js"
fi

if [[ ! -f "$VENDOR_DIR/OrbitControls.js" ]]; then
  echo "Downloading OrbitControls.js 0.169.0 from jsDelivr (HTTPS)..."
  curl -fsSL "$ORBIT_URL" -o "$VENDOR_DIR/OrbitControls.js"
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "[ERROR] python3 was not found. Please install Python 3 to run the local server."
  exit 1
fi

URL="http://127.0.0.1:${PORT}/cutie.html"
echo "Starting safe localhost server at ${URL}"
echo "Press Ctrl+C to stop."

if command -v open >/dev/null 2>&1; then
  (sleep 1 && open "$URL") &
elif command -v xdg-open >/dev/null 2>&1; then
  (sleep 1 && xdg-open "$URL") &
fi

exec python3 -m http.server "$PORT" --bind 127.0.0.1
