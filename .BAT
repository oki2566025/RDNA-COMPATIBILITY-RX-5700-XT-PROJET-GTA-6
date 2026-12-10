@echo off
title GIT REMOTE TO LOCAL SYNC

cd /d "%~dp0"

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
