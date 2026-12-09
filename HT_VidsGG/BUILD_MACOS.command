#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"

echo "============================================"
echo " HT Vids Studio - macOS internal build"
echo "============================================"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "LOI: Bo dong goi nay chi chay tren macOS."
  exit 1
fi

if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  echo "LOI: Chua co Node.js va npm."
  echo "Cai Node.js 24 LTS tu https://nodejs.org/ roi chay lai."
  exit 1
fi

NODE_MAJOR="$(node -p "process.versions.node.split('.')[0]")"
if (( NODE_MAJOR < 22 )); then
  echo "LOI: Can Node.js 22 tro len; khuyen nghi Node.js 24 LTS."
  exit 1
fi

case "$(uname -m)" in
  arm64)
    TARGET="arm64"
    OUTPUT_DIR="dist/mac-arm64"
    ;;
  x86_64)
    TARGET="x64"
    OUTPUT_DIR="dist/mac-x64"
    ;;
  *)
    echo "LOI: Kien truc may Mac khong duoc ho tro: $(uname -m)"
    exit 1
    ;;
esac

echo "May Mac: $(sw_vers -productVersion) / $TARGET"
echo "Node.js: $(node --version)"
echo "Dang cai dependency dung cho macOS..."
npm ci

echo "Dang chay kiem thu..."
npm test

echo "Dang tao DMG va ZIP..."
npm run "desktop:mac:$TARGET"

echo "Dang tao SHA-256..."
find "$OUTPUT_DIR" -maxdepth 1 -type f \( -name '*.dmg' -o -name '*.zip' \) -print0 \
  | sort -z \
  | xargs -0 shasum -a 256 > "$OUTPUT_DIR/SHA256SUMS.txt"

echo
echo "HOAN TAT. Bo cai nam tai: $SCRIPT_DIR/$OUTPUT_DIR"
cat "$OUTPUT_DIR/SHA256SUMS.txt"
open "$OUTPUT_DIR"
