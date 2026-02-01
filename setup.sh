#!/bin/bash

# ==============================================================================
# Script Name: Server Setup Automation
# Description: Automates Tailscale, XRDP, and Firewall config for Zorin/Ubuntu.
# Tested on:   Zorin OS 17 / Ubuntu 22.04 LTS
# ==============================================================================

# Exit immediately if a command exits with a non-zero status
set -e

# Output Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[OK]${NC} $1"
}

# Ensure the script is run as root
if [[ $EUID -ne 0 ]]; then
   echo "Error: This script must be run as root."
   exit 1
fi

# Identify the non-root user (for XRDP permissions)
REAL_USER=${SUDO_USER:-$USER}

echo ">>> Initializing server setup..."

# 1. System Update
log "Updating package lists and upgrading system..."
export DEBIAN_FRONTEND=noninteractive
apt update -y && apt upgrade -y
success "System updated."

# 2. Install Tailscale
log "Installing Tailscale..."
curl -fsSL https://tailscale.com/install.sh | sh
systemctl enable --now tailscaled
success "Tailscale installed."

# 3. Install XRDP & Configure Permissions
log "Installing XRDP and configuring ssl-cert group..."
apt install xrdp -y
# Adding user to ssl-cert group often resolves the XRDP black screen issue
adduser "$REAL_USER" ssl-cert
systemctl restart xrdp
systemctl enable xrdp
success "XRDP configured."

# 4. Power Management (Server Mode)
log "Disabling sleep and suspend targets..."
systemctl mask sleep.target suspend.target hibernate.target hybrid-sleep.target
success "Power management disabled."

# 5. Firewall Configuration
log "Configuring UFW to allow SSH and RDP..."
ufw allow 3389/tcp
ufw --force enable
ufw reload
success "Firewall rules updated."

# 6. Finalization
echo ""
echo "=========================================="
success "Setup finished successfully."
echo "=========================================="
echo "Next Steps:"
echo "1. Run 'sudo tailscale up' to authenticate."
echo "2. Run 'tailscale ip' to view your address."
echo "3. Please log out of the local session before connecting remotely."
echo "=========================================="