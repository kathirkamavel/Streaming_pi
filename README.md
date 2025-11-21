# Raspberry Pi Streaming Setup

This project contains various methods for setting up a Raspberry Pi to stream video, images, and web content to a display for advertising purposes. The primary use case is to output content via HDMI, which can then be converted to coaxial cable to distribute to multiple TVs.

## Project Structure

The repository is divided into several folders, each representing a different approach or component of the streaming system:

-   `backup_pi/`: Contains scripts to launch a Chromium browser in kiosk mode on a Raspberry Pi. This is useful for displaying a single, full-screen web page.
-   `rpi_test/`: A Node.js-based project for serving a local web page that cycles between an image and a video.
-   `test_pi/`: Contains various experimental setups.
    -   `rpi_test 2/`: A Python-based web server using FastAPI to serve a looping image and video display.
    -   `rpi_html/`: HTML files for a more advanced WebRTC (PeerJS) based streaming solution.
    -   `kkva/`: An HTML file that cycles between an image and a video with a start button.

## Setups

### 1. Kiosk Mode with Chromium (`backup_pi`)

This is the simplest method. It uses a systemd service to automatically launch the Chromium browser in kiosk mode on startup.

**Setup:**

1.  Copy the `display.service` file to `/etc/systemd/system/`.
2.  Modify `display.service` to point to your desired URL.
3.  Enable the service with `sudo systemctl enable display.service`.
4.  Start the service with `sudo systemctl start display.service`.

The `start_display.sh` and `exit_kiosk.sh` scripts can be used to manually control the kiosk mode.

### 2. Local Web Server (`rpi_test` and `test_pi/rpi_test 2`)

These folders contain two implementations of a simple web server that displays a looping sequence of an image and a video.

-   **Python/FastAPI version (`test_pi/rpi_test 2`)**:
    -   Install Python and FastAPI: `pip install fastapi uvicorn`
    -   Run the server: `uvicorn app1:app --host 0.0.0.0 --port 8000`
    -   Access the display at `http://<your-pi-ip>:8000`

-   **Node.js version (`rpi_test`)**:
    -   Install Node.js and dependencies: `npm install`
    -   You will need to create a simple static file server in `server.js` as it is currently empty.

### 3. WebRTC Streaming (`test_pi/rpi_html`)

This is a more advanced setup for real-time streaming between two browser windows using PeerJS. It consists of a "parent" (broadcaster) and "child" (viewer) page. The files in this directory are for the "child" or receiver.

## Hardware Setup

1.  **Raspberry Pi**: A Raspberry Pi 3 or 4 is recommended.
2.  **HDMI to Coaxial Converter**: To distribute the HDMI signal over long distances to multiple TVs.
3.  **TVs**: With coaxial inputs.

## Pushing to GitHub

To push this project to your GitHub repository, you can use the following commands:

```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/kathirkamavel/Streaming_pi.git
git push -u origin master
```
