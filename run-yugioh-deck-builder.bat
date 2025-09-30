@echo off
title Yu-Gi-Oh Deck Builder
echo ========================================
echo      Yu-Gi-Oh Deck Builder
echo ========================================
echo.
echo Starting the Yu-Gi-Oh Deck Builder...
echo.

:: Check if Docker is running
docker version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker is not running!
    echo Please start Docker Desktop and try again.
    pause
    exit /b 1
)

:: Create docker-data directory if it doesn't exist
if not exist "docker-data" (
    echo Creating data directory...
    mkdir docker-data
    mkdir docker-data\binders
    mkdir docker-data\decklists
)

:: Stop any existing container
docker stop yugioh-deck-builder >nul 2>&1
docker rm yugioh-deck-builder >nul 2>&1

:: Start the application
echo Starting Yu-Gi-Oh Deck Builder...
echo.
echo The application will be available at: http://localhost:8000
echo.
echo To stop the application, close this window or press Ctrl+C
echo.

docker run --name yugioh-deck-builder ^
    -p 8000:8000 ^
    -v "%cd%\docker-data:/app/docker-data" ^
    atheawesome/yugioh-deck-builder:latest

echo.
echo Yu-Gi-Oh Deck Builder has stopped.
pause