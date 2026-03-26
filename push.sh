#!/data/data/com.termux/files/usr/bin/bash
# push.sh — Upload to GitHub from Termux

echo "[?] Enter your GitHub username:"
read -r GH_USER

echo "[?] Enter repo name (e.g. termux-tracker):"
read -r GH_REPO

git init
git add .
git commit -m "feat: initial tracker release"
git branch -M main
git remote add origin "https://github.com/${GH_USER}/${GH_REPO}.git"
git push -u origin main

echo "[+] Pushed to https://github.com/${GH_USER}/${GH_REPO}"
