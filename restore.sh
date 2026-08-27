#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BACKUP="${1:-}"
if [ -z "$BACKUP" ] || [ ! -f "$BACKUP" ]; then
  echo "Usage: $0 /path/to/ava-backup.tar.gz"
  exit 1
fi
STAMP="$(date +%Y%m%d-%H%M%S)"
tar -czf "$HOME/AVA-backups/ava-before-restore-$STAMP.tar.gz" -C "$ROOT" .
tar -xzf "$BACKUP" -C "$ROOT"
echo "Restored from $BACKUP"
