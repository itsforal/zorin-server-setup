# Zorin OS / Ubuntu Server Setup

A lightweight Bash script designed to streamline the configuration of a Zorin OS or Ubuntu machine for headless server use.

This script automates the installation of Tailscale (VPN) and XRDP (Remote Desktop), while handling common configuration tasks such as firewall rules and power management settings.

## Features

*   **System Maintenance:** Automates `apt update` and `upgrade`.
*   **Remote Access:** Installs **Tailscale** for secure, zero-config remote access.
*   **Desktop Environment:** Sets up **XRDP** and adjusts user permissions to prevent common display issues (e.g., black screen).
*   **Power Config:** Disables sleep and suspend modes to ensure the server remains online.
*   **Security:** Configures **UFW** (Uncomplicated Firewall) to allow traffic on port 3389.

## Prerequisites

*   A fresh install of Zorin OS or Ubuntu (20.04/22.04+).
*   Active internet connection.
*   Root/Sudo privileges.

## Usage

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/YOUR-USERNAME/zorin-server-setup.git
    cd zorin-server-setup
    ```

2.  **Make the script executable:**
    ```bash
    chmod +x setup.sh
    ```

3.  **Run as root:**
    ```bash
    sudo ./setup.sh
    ```

## Post-Installation

Once the script completes, please perform the following to finalize access:

1.  **Authenticate Tailscale:**
    ```bash
    sudo tailscale up
    ```
    Follow the link provided in the terminal to authorize the machine.

2.  **Verify IP Address:**
    ```bash
    tailscale ip
    ```

3.  **Log Out:**
    It is recommended to log out of the physical desktop session to ensure the remote session loads correctly.

## License

This project is open-source and available under the [MIT License](LICENSE).