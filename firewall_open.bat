@echo off
REM ============================================================
REM   LCP Cooling Monitor - Go Build Script
REM   Builds a standalone .exe for Windows (amd64)
REM ============================================================
REM
REM   PREREQUISITES:
REM     1. Install Go from https://go.dev/dl/  (any version 1.21+)
REM     2. Run this script from the lcp-monitor-go folder
REM
REM   OUTPUT:
REM     dist\LCP_Monitor.exe   (standalone, no dependencies)
REM     dist\config.ini        (editable config file)
REM
REM ============================================================

echo ============================================================
echo   LCP Cooling Monitor - Building...
echo ============================================================
echo.

REM Check if Go is installed
where go >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: Go is not installed or not in PATH.
    echo.
    echo Please install Go from: https://go.dev/dl/
    echo Download the Windows .msi installer and run it.
    echo Then re-run this script.
    echo.
    pause
    exit /b 1
)

echo [1/4] Go found:
go version
echo.

REM Download dependencies
echo [2/4] Downloading dependencies...
go mod tidy
if %errorlevel% neq 0 (
    echo ERROR: Failed to download dependencies.
    pause
    exit /b 1
)
echo.

REM Create output directory
echo [3/4] Creating dist folder...
if not exist "dist" mkdir dist
echo.

REM Build the executable
echo [4/4] Building LCP_Monitor.exe ...
set GOOS=windows
set GOARCH=amd64
set CGO_ENABLED=0
go build -ldflags="-s -w" -o dist\LCP_Monitor.exe .
if %errorlevel% neq 0 (
    echo ERROR: Build failed.
    pause
    exit /b 1
)

REM Copy config file next to .exe
copy /Y config.ini dist\config.ini >nul

echo.
echo ============================================================
echo   BUILD SUCCESSFUL!
echo ============================================================
echo.
echo   Output files:
echo     dist\LCP_Monitor.exe  (standalone executable)
echo     dist\config.ini       (edit this to change settings)
echo.
echo   To run:
echo     1. Edit dist\config.ini with your SNMP device IP/OIDs
echo     2. Double-click dist\LCP_Monitor.exe
echo     3. Open browser: http://YOUR_SERVER_IP:5000
echo.
echo   To deploy to server:
echo     Copy the entire "dist" folder to the server.
echo     No Go or Python installation needed on the server!
echo.
pause
