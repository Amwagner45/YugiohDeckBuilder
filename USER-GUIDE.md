# Yu-Gi-Oh Deck Builder - Easy Setup

This is a simple Yu-Gi-Oh deck builder application that runs in your web browser.

## Requirements

- **Docker Desktop** - Download from: https://www.docker.com/products/docker-desktop
- Windows 10/11

## Quick Start

### First Time Setup

1. **Install Docker Desktop** from the link above
2. **Start Docker Desktop** and wait for it to fully load
3. **Double-click** `setup-yugioh-deck-builder.bat`
4. Wait for the download to complete (this may take several minutes)

### Running the Application

1. **Double-click** `run-yugioh-deck-builder.bat`
2. Wait for the application to start
3. **Open your web browser** and go to: http://localhost:8000
4. Start building your Yu-Gi-Oh decks!

### Stopping the Application

- Close the command window that opened when you ran the application
- Or press `Ctrl+C` in the command window

## Your Data

All your decks and card collections are saved in the `docker-data` folder. This folder will be created automatically when you first run the application.

## Sharing with Friends

You can share these `.bat` files with friends who also want to use the deck builder. They just need to:

1. Install Docker Desktop
2. Run the setup script once
3. Use the run script whenever they want to use the application

## Troubleshooting

**"Docker is not running" error:**
- Make sure Docker Desktop is installed and started
- Look for the Docker whale icon in your system tray
- Wait for Docker Desktop to fully start before running the scripts

**Application won't load in browser:**
- Make sure the run script is still running (don't close the command window)
- Try refreshing the page at http://localhost:8000
- Wait a minute for the application to fully start

**Need help?**
- Check that Docker Desktop is running
- Try restarting Docker Desktop
- Make sure no other applications are using port 8000