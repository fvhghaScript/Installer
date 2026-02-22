#!/usr/bin/env bash
set -euo pipefail
#### BASIC PYTHON REQUIREMENTS AND AAA PANEL INSTALLTION FOR DEB UBUNTU 
### THIS IS NOT FOR SALE

ART='
 _____       _           _             ____            _       _   
|  ___|_   _| |__   __ _| |__   __ _  / ___|  ___ _ __(_)_ __ | |_ 
| |_  \ \ / / '\''_ \ / _` | '\''_ \ / _` | \___ \ / __| '\''__| | '\''_ \| __|
|  _|  \ V /| | | | (_| | | | | (_| |  ___) | (__| |  | | |_) | |_ 
|_|     \_/ |_| |_|\__, |_| |_|\__,_| |____/ \___|_|  |_| .__/ \__|
                   |___/                                |_|         
'

APP_DIR_DEFAULT="$HOME/app"

install_python_requirements() {
  APP_DIR="${1:-$APP_DIR_DEFAULT}"
  VENV_DIR="$APP_DIR/.venv"

  sudo apt update
  sudo apt -y upgrade
  sudo apt install -y python3 python3-venv python3-pip ca-certificates curl

  mkdir -p "$APP_DIR"
  cd "$APP_DIR"

  python3 -m venv "$VENV_DIR"
  source "$VENV_DIR/bin/activate"
  python -m pip install --upgrade pip setuptools wheel

  if ! grep -qxF "alias rtxt='rm -f -- *.txt'" "$HOME/.bashrc"; then
    echo "alias rtxt='rm -f -- *.txt'" >> "$HOME/.bashrc"
  fi
  alias rtxt='rm -f -- *.txt'

  pip install "requests[socks]" beautifulsoup4 lxml pytz colorama urllib3

  echo
  echo "Python environment installed at $APP_DIR"
}

install_aapanel() {
  sudo apt update
  sudo apt -y upgrade
  sudo apt install -y curl wget

  wget -O install-aapanel.sh http://www.aapanel.com/script/install-ubuntu_6.0_en.sh
  sudo bash install-aapanel.sh

  echo
  echo "aaPanel installation finished."
}

while true; do
  clear
  echo "$ART"
  echo
  echo "1) Install Basic Python requirements (for chk etc)"
  echo "2) Install aaPanel"
  echo "3) Exit"
  echo
  read -r -p "Select option [1-3]: " choice

  case "${choice:-}" in
    1)
      read -r -p "App directory (default: $APP_DIR_DEFAULT): " appdir
      install_python_requirements "${appdir:-$APP_DIR_DEFAULT}"
      read -r -p "Press Enter to continue..." _
      ;;
    2)
      install_aapanel
      read -r -p "Press Enter to continue..." _
      ;;
    3)
      exit 0
      ;;
    *)
      echo "Invalid option."
      sleep 1
      ;;
  esac
done