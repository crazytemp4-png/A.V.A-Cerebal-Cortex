#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BACKUP_DIR="$HOME/AVA-backups"
mkdir -p "$BACKUP_DIR"
STAMP="$(date +%Y%m%d-%H%M%S)"
tar --exclude='./.git' -czf "$BACKUP_DIR/ava-before-update-$STAMP.tar.gz" -C "$ROOT" .
echo "Backup created: $BACKUP_DIR/ava-before-update-$STAMP.tar.gz"

if [ -f "$ROOT/config/ava.env" ]; then
  # shellcheck disable=SC1091
  . "$ROOT/config/ava.env"
fi

if [ -d "$ROOT/.git" ]; then
  git -C "$ROOT" fetch --prune
  git -C "$ROOT" pull --ff-only
  echo "AVA updated from the configured Git repository."
else
  echo "No Git repository found. This copy was backed up but not remotely updated."
  echo "To enable Git updates, clone the project from your trusted repository."
