#!/usr/bin/env bash
set -e

echo "[+] Starting Xvfb virtual display..."
Xvfb :1 -screen 0 1280x800x24 &
export DISPLAY=:1
sleep 1

echo "[+] Starting Fluxbox window manager..."
fluxbox &
sleep 1

echo "[+] Starting x11vnc server..."
x11vnc -display :1 -nopw -listen localhost -forever &
sleep 1

echo "[+] Starting noVNC web proxy on port 6080..."
websockify --web /usr/share/novnc 127.0.0.1:6080 localhost:5900 &
sleep 1

echo "[+] Launching Burp Suite Community Edition..."
if [ -f /opt/burp/burpsuite_community.jar ]; then
    java -jar /opt/burp/burpsuite_community.jar &
else
    echo "[-] Burp Suite JAR not found in /opt/burp"
fi

echo "[✓] Burp Suite Web GUI is now running!"
echo "[✓] Open the 'Ports' tab in VS Code / Codespaces and forward port 6080, or visit: http://localhost:6080/vnc.html"

wait
