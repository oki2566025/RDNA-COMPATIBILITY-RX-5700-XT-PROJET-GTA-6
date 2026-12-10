@echo off
chcp 65001 >nul
title GIT REMOTE TO LOCAL SYNC

set "REPO1=https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"
set "REPO2=https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"

cd /d "%~dp0"

git remote get-url origin1 >nul 2>&1
if errorlevel 1 git remote add origin1 "%REPO1%"

git remote get-url origin2 >nul 2>&1
if errorlevel 1 git remote add origin2 "%REPO2%"

echo ==========================================
echo       SYNCHRONISATION DU PROJET
echo ==========================================
echo.
echo 1. GITHUB (origin1)
echo 2. GTAHUB (origin2)
echo.

set "REMOTE="
set /p CHOICE=Choisir le depot :

if "%CHOICE%"=="1" set "REMOTE=origin1"
if "%CHOICE%"=="2" set "REMOTE=origin2"

if not defined REMOTE (
    echo.
    echo CHOIX INVALIDE.
    pause
    exit /b
)

echo.
echo Recuperation des modifications distantes...

git fetch %REMOTE%

if errorlevel 1 (
    echo ERREUR DE RECUPERATION.
    pause
    exit /b
)

echo.
echo Application des mises a jour du depot...

git pull %REMOTE% main

if errorlevel 1 (
    echo ERREUR DE SYNCHRONISATION.
    pause
    exit /b
)

echo.
echo ==========================================
echo       SYNCHRONISATION TERMINEE
echo ==========================================
pause
