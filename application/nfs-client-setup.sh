#!/bin/bash

set -euo pipefail

NFS_SERVER="192.168.1.30"
NFS_SHARE="/srv/nfs/wordpress"
MOUNT_POINT="/var/www/html/wp-content/uploads"

dnf install -y nfs-utils

mkdir -p "$MOUNT_POINT"

# Configure persistent NFS mount
ENTRY="$NFS_SERVER:$NFS_SHARE $MOUNT_POINT nfs vers=4,_netdev,nofail 0 0"

grep -Fqx "$ENTRY" /etc/fstab || echo "$ENTRY" >> /etc/fstab

systemctl daemon-reload
mount "$MOUNT_POINT"

# Allow Apache to access NFS storage
setsebool -P httpd_use_nfs on

# Verify mount
findmnt "$MOUNT_POINT"

echo "NFS client configuration completed."
