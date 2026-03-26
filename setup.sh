#!/data/data/com.termux/files/usr/bin/bash
# setup.sh — Install dependencies for tracker

echo "[*] Updating packages..."
pkg update -y && pkg upgrade -y

echo "[*] Installing required packages..."
pkg install -y termux-api python3 git

echo "[*] Granting Termux permissions..."
echo "    → Open Termux:API app and grant all permissions"
echo "    → Also enable: Location, SMS in Android Settings > Apps > Termux"

echo "[+] Setup complete. Run: bash tracker.sh"
