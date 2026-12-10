@echo off
chcp 65001 >nul
title FORCE GIT UPLOAD

git init

set "REPO1=https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"
set "REPO2=https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"

cd /d "%~dp0"

git remote get-url origin1 >nul 2>&1
if errorlevel 1 git remote add origin1 "%REPO1%"

git remote get-url origin2 >nul 2>&1
if errorlevel 1 git remote add origin2 "%REPO2%"

:MENU
cls
echo ==========================================
echo          CHOIX DU DEPOT DISTANT
echo ==========================================
echo.
echo 1. GITHUB (origin1)
echo 2. GTAHUB (origin2)
echo.

set "CHOICE="
set "REMOTE="
set /p CHOICE=Choisir le depot :

if "%CHOICE%"=="1" set "REMOTE=origin1"
if "%CHOICE%"=="2" set "REMOTE=origin2"

if not defined REMOTE (
    echo.
    echo CHOIX INVALIDE.
    pause
    goto MENU
)

git add -A
git commit -m "upd"
git branch -M main
git push -u %REMOTE% main --force

echo.
echo UPLOAD TERMINE !
echo DEPOT UTILISE : %REMOTE%
pause
goto MENU
