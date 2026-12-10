@echo off
chcp 65001 >nul
title TELECHARGEMENT DEPOT GTA HUB

cd /d "%~dp0"

echo Recuperation du depot distant...
git fetch origin

if errorlevel 1 (
    echo ERREUR DE TELECHARGEMENT
    pause
    exit /b
)

echo Extraction des fichiers dans le dossier actuel...
git checkout origin/main -- .

echo.
echo TELECHARGEMENT TERMINE !
echo Fichiers extraits ici :
echo %CD%
pause
