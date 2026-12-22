#!/bin/bash

# install dependencies
echo "Installing python pip..."
sudo apt install -y python3-pip
echo "Installing python venv..."
sudo apt install -y python3.12-venv
echo "Initing python venv..."
python3 -m venv .venv
echo "Activating pyhton venv..."
source .venv/bin/activate
echo "Updating pip..."
pip install --upgrade pip
echo "Installing playwright..."
pip install '.[playwright]'
echo "Installing chromium..."
playwright install chromium
playwright install-deps chromium
echo "Installing xdg-open dependency..."
sudo apt install -y xdg-utils

# idk what this does..
set -euo pipefail

CONFIG_DIR="$HOME/.config/easyatcal"
CONFIG="$CONFIG_DIR/config.yaml"

# Init config file
mkdir -p "$CONFIG_DIR"
cat > "$CONFIG" <<'EOF'
easyatwork:
  email: ""
backend: ics
EOF

# Read user email
read -rp "Your easy@work e-mail : " EMAIL

# Replace/insert email in config file
sed -i.bak "s|^  email:.*|  email: \"${EMAIL}\"|" "$CONFIG"
rm -f "$CONFIG.bak"

echo "✓ Config updated."

# Login: prompts for password & opens headless Chromium
eaw-sync login

# Sync easy@work schedule with user's agenda
eaw-sync sync
