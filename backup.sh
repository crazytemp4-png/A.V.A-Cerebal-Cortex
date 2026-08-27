#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$HOME/AVA-backups"
mkdir -p "$DEST"
STAMP="$(date +%Y%m%d-%H%M%S)"
tar --exclude='./.git' -czf "$DEST/ava-$STAMP.tar.gz" -C "$ROOT" .
echo "Created $DEST/ava-$STAMP.tar.gz"
