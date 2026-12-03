#!/bin/bash
# Installation du serveur VNC, de XFCE, de noVNC et de websockify (Ubuntu 24.04)
set -e
sudo apt update && sudo apt upgrade -y
sudo apt install -y tigervnc-standalone-server xfce4 xfce4-goodies git websockify
sudo git clone https://github.com/novnc/noVNC.git /opt/noVNC
mkdir -p ~/.vnc
cp "$(dirname "$0")/xstartup" ~/.vnc/xstartup
chmod +x ~/.vnc/xstartup
echo "Ensuite : vncserver :1"
