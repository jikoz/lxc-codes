#!/usr/bin/env bash
set -e
# Colors
RESET="\e[0m"
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"
PURPLE="\e[35m"
WHITE="\e[97m"
RESET="\e[0m"
BOLD="\e[1m"
clear
cat << "EOF"
 ██╗██╗██╗  ██╗ ██████╗ ███████╗██╗   ██╗████████╗
     ██║██║██║ ██╔╝██╔═══██╗╚══███╔╝╚██╗ ██╔╝╚══██╔══╝
     ██║██║█████╔╝ ██║   ██║  ███╔╝  ╚████╔╝    ██║   
██   ██║██║██╔═██╗ ██║   ██║ ███╔╝    ╚██╔╝     ██║   
╚█████╔╝██║██║  ██╗╚██████╔╝███████╗   ██║      ██║   
 ╚════╝ ╚═╝╚═╝  ╚═╝ ╚═════╝ ╚══════╝   ╚═╝      ╚═╝
EOF
echo "╔══════════════════╗"
echo "║CODE MADE BY JIKOZYT ║"
echo "╚══════════════════╝"
sleep 2
# Options
echo ""
echo -e "${CYAN}1${RESET} ➤ Install In Debian"
echo -e "${CYAN}2${RESET} ➤ Install In Ubuntu"
echo -e "${CYAN}3${RESET} ➤ Exit"
echo -e ""
read -p "Select option [1-3] ➜ " opt

case $opt in
  1)
   echo -e "${YELLOW}${BOLD}INSTALLING SNAPD ✨"
   sudo apt install snapd -y
   if [ $? -ne 0 ]; then
  echo "❌ SNAPD INSTALLATION FAILED"
  exit 1
fi
   echo -e "${YELLOW}${BOLD}ENABLING SNAPD.SOCKET ✨"
   sudo systemctl enable --now snapd.socket
   if [ $? -ne 0 ]; then
  echo "❌ ENABLING SNAPD FAILED"
  exit 1
fi
   sudo ln -s /var/lib/snapd/snap /snap
   echo -e "${YELLOW}${BOLD}INSTALLING LXD ✨"
   sudo snap install lxd
   if [ $? -ne 0 ]; then
  echo "❌ LXD INSTALLATION FAILED"
  exit 1
fi
   sudo usermod -aG lxd $USER  
   newgrp lxd
   echo -e "${YELLOW}${BOLD}LXD INIT ✨"
   sudo lxd init
   if [ $? -ne 0 ]; then
  echo "❌ INIT FAILED"
  exit 1
  ;;
  2)
   sudo apt update && sudo apt upgrade -y
   sudo apt install lxc lxc-utils -y
   if [ $? -ne 0 ]; then
  echo "❌ lxc utils installation failed"
  exit 1
fi
   sudo apt install snapd -y
   if [ $? -ne 0 ]; then
  echo "❌ snapd installation failed"
  exit 1
fi
   sudo systemctl enable --now snapd.socket
   if [ $? -ne 0 ]; then
  echo "❌ enabling failed"
  exit 1
fi
   sudo snap install lxd
   if [ $? -ne 0 ]; then
  echo "❌ lxd installation failed"
  exit 1
fi
   sudo usermod -aG lxd $USER
   newgrp lxd
   sudo lxd init
   if [ $? -ne 0 ]; then
  echo "❌ init failed"
  exit 1
fi
   sudo apt update
   sudo apt install lxc lxc-utils bridge-utils uidmap -y
   if [ $? -ne 0 ]; then
  echo "❌ installation failed"
  exit 1
fi
;;
  3)
   exit 0
;;
esac
