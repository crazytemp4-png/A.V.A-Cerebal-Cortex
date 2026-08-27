#!/data/data/com.termux/files/usr/bin/bash
set -e
pkg update -y
pkg install -y python git curl
mkdir -p "$HOME/AVA-backups"
echo "AVA dependencies installed."
echo "Run: python3 main.py"
