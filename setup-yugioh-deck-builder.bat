@echo off
title Yu-Gi-Oh Deck Builder - Setup
echo ========================================
echo    Yu-Gi-Oh Deck Builder - Setup
echo ========================================
echo.
echo This will download the Yu-Gi-Oh Deck Builder application.
echo Please make sure Docker Desktop is installed and running.
echo.
pause

echo Checking if Docker is running...
docker version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker is not running or not installed!
    echo Please install Docker Desktop and make sure it's running.
    echo Download from: https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

echo Docker is running! Downloading Yu-Gi-Oh Deck Builder...
echo This may take a few minutes depending on your internet speed.
echo.

docker pull atheawesome/yugioh-deck-builder:latest

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo   Setup Complete!
    echo ========================================
    echo.
    echo The Yu-Gi-Oh Deck Builder has been downloaded successfully!
    echo You can now run "Run Yu-Gi-Oh Deck Builder.bat" to start the application.
    echo.
) else (
    echo.
    echo ERROR: Failed to download the application.
    echo Please check your internet connection and try again.
    echo.
)

pause