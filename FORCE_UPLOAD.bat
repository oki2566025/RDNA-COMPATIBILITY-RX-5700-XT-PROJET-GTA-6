@echo off
chcp 65001 >nul
title FORCE GIT UPLOAD
set "REPO=https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"
git init
git remote add origin "%REPO%"

cd /d "%~dp0"

git add -A
git commit -m "upd"
git branch -M main
git push -u origin main --force
