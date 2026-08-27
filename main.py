#!/usr/bin/env python3
from datetime import datetime

def main():
    print("AVA — Linux AI Assistant")
    print(f"Started: {datetime.now().isoformat(timespec='seconds')}")
    print("Type 'help' for commands or 'exit' to quit.")
    while True:
        try:
            cmd = input("AVA> ").strip().lower()
        except (EOFError, KeyboardInterrupt):
            print()
            break
        if cmd in {"exit", "quit"}:
            break
        if cmd == "help":
            print("Commands: help, status, time, exit")
        elif cmd == "status":
            print("AVA is running.")
        elif cmd == "time":
            print(datetime.now().isoformat(timespec="seconds"))
