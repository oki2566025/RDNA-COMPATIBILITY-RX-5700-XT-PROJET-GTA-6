@echo off
chcp 65001 >nul
title GIT REMOTE FILE MANAGER

set "REPO1=https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"
set "REPO2=https://github.com/oki2566025/RDNA-COMPATIBILITY-RX-5700-XT-PROJET-GTA-6.git"

cd /d "%~dp0"

:MENU
cls
echo ==========================================
echo       SUPPRESSION DU DEPOT DISTANT
echo ==========================================
echo.
echo 1. GITHUB (origin1)
echo 2. GTAHUB (origin2)
echo.

git remote get-url origin1 >nul 2>&1
if errorlevel 1 git remote add origin1 "%REPO1%"

git remote get-url origin2 >nul 2>&1
if errorlevel 1 git remote add origin2 "%REPO2%"

set "REMOTE="
set /p ORIGIN=Choisir le depot :

if "%ORIGIN%"=="1" set "REMOTE=origin1"
if "%ORIGIN%"=="2" set "REMOTE=origin2"

if not defined REMOTE goto MENU

git fetch %REMOTE%
if errorlevel 1 goto ERROR

set /a COUNT=0

for /f "delims=" %%F in ('git ls-tree -r --name-only %REMOTE%/main') do (
    set /a COUNT+=1
    call echo %%COUNT%%. %%F
    call set "FILE_%%COUNT%%=%%F"
)

echo.
echo ALL. SUPPRIMER TOUS LES FICHIERS DISTANTS
echo 0. QUITTER
echo.

set /p CHOICE=Numero du fichier ou ALL :

if "%CHOICE%"=="0" exit /b
if /i "%CHOICE%"=="ALL" goto DELETE_ALL

call set "SELECTED=%%FILE_%CHOICE%%%"

if not defined SELECTED goto MENU

git update-index --force-remove -- "%SELECTED%"
if errorlevel 1 goto ERROR

goto COMMIT

:DELETE_ALL
echo.
echo Suppression de tous les fichiers de l'index Git Veuillez patienter ...
git ls-tree -r --name-only %REMOTE%/main > "%TEMP%\git_remote_files.txt"

for /f "usebackq delims=" %%F in ("%TEMP%\git_remote_files.txt") do (
    git update-index --force-remove -- "%%F"
)

:COMMIT
git commit -m "Remove remote files"
if errorlevel 1 goto ERROR

git push %REMOTE% HEAD:main
if errorlevel 1 goto ERROR

echo.
echo SUPPRESSION DU DEPOT DISTANT TERMINEE !
echo TES FICHIERS LOCAUX SONT CONSERVES.
pause
goto MENU

:ERROR
echo.
echo ERREUR : OPERATION IMPOSSIBLE.
pause
goto MENU
