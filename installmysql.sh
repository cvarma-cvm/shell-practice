#!/bin/bash

SCRIPT_PATH="$0"

# 1. Check if the script file has execute permission for the current user
if [ ! -x "$SCRIPT_PATH" ]; then
    echo "Execute permission missing on '$SCRIPT_PATH'. Adding execute permission for current user..."
    chmod u+x "$SCRIPT_PATH"

    # Re-run the script with execute permission now set
    exec "$SCRIPT_PATH" "$@"
fi

# 2. Ensure root privileges are available (prompt for password via sudo if needed)
if [ "$(id -u)" -ne 0 ]; then
    echo "Root access is required to install MySQL. Please enter your password:"
    if ! sudo -v; then
        echo "Authentication failed. Exiting."
        exit 1
    fi
    # Re-execute the entire script as root via sudo
    exec sudo "$SCRIPT_PATH" "$@"
fi

# 3. Install and start MySQL on Red Hat Enterprise Linux
echo "Installing MySQL server..."
dnf install -y mysql-server || exit 1

echo "Enabling and starting mysqld service..."
systemctl enable --now mysqld || exit 1

echo "MySQL installation complete. Checking service status..."
systemctl status mysqld --no-pager