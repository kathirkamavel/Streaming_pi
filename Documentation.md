# Raspberry Pi Streaming System Documentation

## 1. Introduction

This document provides a detailed overview of the Raspberry Pi Streaming System, a project designed for displaying advertisements and informational content on multiple screens. The system leverages a Raspberry Pi to output media content, which is then distributed to numerous televisions.

The core of the setup involves a Raspberry Pi sending an HDMI signal to a media converter. This converter transforms the HDMI signal into a coaxial signal, allowing it to be easily split and sent to multiple TVs over long distances. This is a cost-effective solution for synchronized content display in commercial or public spaces.

## 2. System Components

### 2.1. Hardware

-   **Raspberry Pi**: The central processing unit of the system. A Raspberry Pi 3 or 4 is recommended for smooth video playback.
-   **MicroSD Card**: For the Raspberry Pi's operating system and project files.
-   **HDMI Cable**: To connect the Raspberry Pi to the media converter.
-   **HDMI to Coaxial Converter**: This device takes the HDMI output from the Pi and converts it to a coaxial signal.
-   **Coaxial Cables and Splitters**: To distribute the signal to multiple TVs.
-   **Televisions**: Any number of TVs with coaxial inputs.

### 2.2. Software

The project repository contains several software approaches to achieve the streaming goal:

1.  **Chromium in Kiosk Mode**: A simple and reliable method for displaying a web page in full-screen mode.
2.  **Local Web Server**: A self-contained solution where the Raspberry Pi hosts a web page with the content to be displayed.
3.  **WebRTC Streaming**: A more complex, real-time streaming solution for low-latency applications.

## 3. Software Setups in Detail

### 3.1. Kiosk Mode with Chromium (`backup_pi`)

This setup is ideal for displaying a single, static web page, such as a dashboard or a web-based presentation.

-   `display.service`: A systemd service file that ensures the Chromium browser starts automatically on boot and relaunches if it crashes. It's configured to open a specific URL in kiosk mode.
-   `start_display.sh`: A shell script to manually start the Chromium kiosk mode. It includes a check to wait for the server to be online before launching the browser.
-   `exit_kiosk.sh`: A script to stop the kiosk mode service and kill any running Chromium processes.

**To use this setup:**

1.  Modify the URL in `display.service` and `start_display.sh` to your target web page.
2.  Place `display.service` in `/etc/systemd/system/`.
3.  Run `sudo systemctl enable display.service` to have it start on boot.

### 3.2. Local Web Server

This approach is useful when you want to display locally stored content without relying on an external web server.

#### 3.2.1. Python/FastAPI Version (`test_pi/rpi_test 2`)

This is a complete, working example of a local web server.

-   `app1.py`: A Python script using the FastAPI framework to create a simple web server. It serves all files in the current directory.
-   `index.html`: The main page, which uses an iframe to cycle between `image.html` and `video.html`.
-   `image.html`: Displays a static image.
-   `video.html`: Plays a video on loop.
-   `assets/`: Contains the image and video files.

**To run this server:**

1.  Install the necessary Python libraries: `pip install fastapi uvicorn`
2.  Navigate to the `test_pi/rpi_test 2` directory.
3.  Run the command: `uvicorn app1:app --host 0.0.0.0 --port 8000`

#### 3.2.2. Node.js Version (`rpi_test`)

This version is conceptually similar to the Python version but requires a web server implementation in `server.js`.

-   `package.json`: Defines the project dependencies (currently only `ws`, which is not used in the static file serving context).
-   `server.js`: This file is currently empty. A simple static file server would need to be added here. For example, using the `express` framework.

### 3.3. WebRTC Streaming (`test_pi/rpi_html`)

This is the most advanced setup, designed for real-time, peer-to-peer streaming.

-   `rpi.html` and `rpi_again.html`: These files contain the client-side code for a "child" device in a PeerJS-based streaming setup. The device connects to a PeerJS server and waits for a "parent" device to initiate a stream.
-   **PeerJS**: A JavaScript library that simplifies WebRTC peer-to-peer connections.

This setup is more complex and would require a separate "parent" or broadcaster page to capture and send the stream.

## 4. Conclusion

This project provides a flexible and scalable solution for multi-screen advertising and information display. The choice of which software setup to use will depend on the specific requirements of the application, from the simplicity of the kiosk mode to the real-time capabilities of WebRTC.
