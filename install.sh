#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_FILE="/etc/default/grub.bak.$(date +%Y%m%d_%H%M%S)"

# Backup current grub config
if [ -f /etc/default/grub ]; then
    echo "Backing up existing /etc/default/grub to $BACKUP_FILE..."
    sudo cp -v /etc/default/grub "$BACKUP_FILE"
fi

# Copy new grub settings
echo "Copying new grub settings..."
sudo cp -v "$SCRIPT_DIR/grub" /etc/default/grub

# Regenerate grub config
echo "Regenerating GRUB configuration..."
sudo grub-mkconfig -o /boot/grub/grub.cfg

echo "✓ All set! Reboot to apply changes."

