#!/bin/bash

set -euo pipefail

APP_IP="192.168.1.20"

read -r -s -p "Enter WordPress database password: " DB_PASSWORD
echo

# Restrict password characters for safe SQL interpolation
if [[ ! "$DB_PASSWORD" =~ ^[a-zA-Z0-9_@%+=.-]{16,}$ ]]; then
    echo "Use at least 16 permitted password characters."
    exit 1
fi

# Install MariaDB
dnf install -y mariadb-server firewalld

# Enable services
systemctl enable --now mariadb
systemctl enable --now firewalld

# Configure remote database connectivity
cat > /etc/my.cnf.d/wordpress.cnf <<CONF
[mysqld]
bind-address=0.0.0.0
CONF

systemctl restart mariadb

# Create database and restricted database user
mariadb <<SQL
CREATE DATABASE IF NOT EXISTS wordpress;
CREATE USER IF NOT EXISTS 'wpuser'@'$APP_IP'
IDENTIFIED BY '$DB_PASSWORD';
GRANT ALL PRIVILEGES ON wordpress.* TO 'wpuser'@'$APP_IP';
FLUSH PRIVILEGES;
SQL

# Allow MariaDB access only from the application server
firewall-cmd --permanent --add-rich-rule="rule family=ipv4 source address=$APP_IP/32 port port=3306 protocol=tcp accept"

firewall-cmd --reload

echo "MariaDB configuration completed."
