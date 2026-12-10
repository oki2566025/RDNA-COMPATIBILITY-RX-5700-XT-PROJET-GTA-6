@echo off
title GIT REMOTE TO LOCAL SYNC

cd /d "%~dp0"

echo ==========================================
echo       SYNCHRONISATION DU PROJET
echo ==========================================
echo.
echo Recuperation des modifications distantes...

git fetch origin

echo.
echo Application des mises a jour du depot...

git pull origin main

echo.
echo ==========================================
echo       SYNCHRONISATION TERMINEE
echo ==========================================
