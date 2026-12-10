@echo off
chcp 65001 >nul
title TELECHARGEMENT DEPOT GTA HUB

set "REPO1=https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"
set "REPO2=https://git.gtahub.st/oki25660/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"

cd /d "%~dp0"

git remote get-url origin1 >nul 2>&1
if errorlevel 1 (
    git remote add origin1 "%REPO1%"
) else (
    git remote set-url origin1 "%REPO1%"
)

git remote get-url origin2 >nul 2>&1
if errorlevel 1 (
    git remote add origin2 "%REPO2%"
) else (
    git remote set-url origin2 "%REPO2%"
)

echo ==========================================
echo       CHOIX DU DEPOT DISTANT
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
    echo CHOIX INVALIDE.
    pause
    exit /b
)

echo.
echo Recuperation du depot distant...
git fetch %REMOTE%

if errorlevel 1 (
    echo ERREUR DE TELECHARGEMENT
    pause
    exit /b
)

echo Extraction des fichiers dans le dossier actuel...
git checkout %REMOTE%/main -- .

if errorlevel 1 (
    echo ERREUR D'EXTRACTION
    pause
    exit /b
)

echo.
echo TELECHARGEMENT TERMINE !
echo Fichiers extraits ici :
echo %CD%
pause
