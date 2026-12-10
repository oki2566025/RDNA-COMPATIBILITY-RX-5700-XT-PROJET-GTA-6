@echo off
rem ==========================================================================
rem  Lancer-SeriesS-DEBUG.bat
rem
rem  Diagnostic launcher for the GTA VI title (CNF / larp-amd) on the AMD
rem  Radeon RX 5700 XT (RDNA 1 / gfx1010), as an Xbox Series S.
rem
rem  Full path of this file on this PC:
rem  C:\Users\OKI\AppData\Local\AmericasLauncher\larp-main\Lancer-SeriesS-DEBUG.bat
rem
rem  It starts the game through LARP-AMD with the debug passes switched on
rem  (D3D12 debug layer, barycentric fallback, pipeline debugging) and keeps
rem  the logs of the run in a new timestamped folder under logs\DEBUG\
rem  (one folder per launch; old reports are never overwritten).
rem
rem  Started during the Phase 1 barycentric fallback validation of the work
rem  on the missing Direct3D 12 barycentrics of the RX 5700 XT.
rem ==========================================================================
setlocal
set "DEBUG_LAUNCHER_BAT=%~dp0"
set "DEBUG_LAUNCHER_PS1=%DEBUG_LAUNCHER_BAT%bin\Lancer-SeriesS-DEBUG.ps1"
if not exist "%DEBUG_LAUNCHER_PS1%" (
    echo [Lancer-SeriesS-DEBUG.bat] ERROR: the debug driver is missing : "%DEBUG_LAUNCHER_PS1%"
    echo [Lancer-SeriesS-DEBUG.bat] ERROR: create bin\Lancer-SeriesS-DEBUG.ps1 first.
    pause
    exit /b 1
)
if not exist "%DEBUG_LAUNCHER_BAT%bin\larp.exe" (
    echo [Lancer-SeriesS-DEBUG.bat] ERROR: the LARP binary is missing : "%DEBUG_LAUNCHER_BAT%bin\larp.exe"
    pause
    exit /b 1
)
if not exist "%DEBUG_LAUNCHER_BAT%game-dir.txt" (
    echo [Lancer-SeriesS-DEBUG.bat] ERROR: game-dir.txt is missing : "%DEBUG_LAUNCHER_BAT%game-dir.txt"
    pause
    exit /b 1
)
echo [Lancer-SeriesS-DEBUG.bat] debug launch of the game as an Xbox Series S through LARP-AMD.
echo [Lancer-SeriesS-DEBUG.bat] the run, its logs and its report go to logs\DEBUG\<timestamp>\
powershell -NoProfile -ExecutionPolicy Bypass -STA -File "%DEBUG_LAUNCHER_PS1%" -SeriesS %*

endlocal & exit /b %ERRORLEVEL%
