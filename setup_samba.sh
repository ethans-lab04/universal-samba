#!/bin/bash
# =======================================
# Ethan's Working Samba Setup – Ubuntu 25.10
# =======================================

set -e

sudo apt update
sudo apt install -y samba smbclient ufw

sudo mkdir -p /srv/samba/public
sudo chmod 777 /srv/samba/public

sudo ufw allow samba

sudo smbpasswd -a testbed
sudo smbpasswd -e testbed

sudo mkdir -p /srv/samba/private
sudo chown testbed:testbed /srv/samba/private
sudo chmod 770 /srv/samba/private

sudo systemctl restart smbd

echo "✅ Samba setup complete!"
echo "Access at: \\\\$(hostname -I | awk '{print $1}')\\private"
