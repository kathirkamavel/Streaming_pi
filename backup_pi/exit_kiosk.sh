#!/bin/bash
# Stop the display service
sudo systemctl stop display.service

# Kill any leftover Chromium processes
pkill -f chromium