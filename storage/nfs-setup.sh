#!/bin/bash

set -euo pipefail

APP_IP="192.168.1.20"
NFS_DIR="/srv/nfs/wordpress"

# Install required packages
dnf install -y nfs-utils firewalld

# Enable services
systemctl enable --now nfs-server firewalld

# Create shared storage
mkdir -p "$NFS_DIR"

chown 48:48 "$NFS_DIR"
chmod 775 "$NFS_DIR"

# Restrict NFS access to application server
mkdir -p /etc/exports.d

echo "$NFS_DIR $APP_IP(rw,sync,root_squash,no_subtree_check)" \
> /etc/exports.d/wordpress.exports

# Apply NFS exports
exportfs -rav

# Allow NFSv4 traffic from application server
firewall-cmd --permanent --add-rich-rule="rule family=ipv4 source address=$APP_IP/32 port port=2049 protocol=tcp accept"

firewall-cmd --reload

# Verify exports
exportfs -v

echo "NFS storage configuration completed."
