#!/bin/bash

set -euo pipefail

DB_HOST="192.168.1.10"
DB_NAME="wordpress"
DB_USER="wpuser"

# Install required packages
dnf install -y httpd php php-mysqlnd php-gd \
php-xml php-mbstring php-fpm wget tar \
firewalld policycoreutils-python-utils

# Enable services
systemctl enable --now httpd php-fpm firewalld

# Download and extract WordPress
wget -O /tmp/wordpress.tar.gz \
https://wordpress.org/latest.tar.gz

tar -xzf /tmp/wordpress.tar.gz -C /tmp

cp -r /tmp/wordpress/. /var/www/html/

# Configure ownership and permissions
chown -R root:apache /var/www/html

find /var/www/html -type d -exec chmod 755 {} \;
find /var/www/html -type f -exec chmod 644 {} \;

# Configure WordPress upload directory
mkdir -p /var/www/html/wp-content/uploads
chown -R apache:apache /var/www/html/wp-content/uploads

# Configure SELinux
setsebool -P httpd_can_network_connect_db on

semanage fcontext -a -t httpd_sys_rw_content_t \
"/var/www/html/wp-content/uploads(/.*)?"

restorecon -Rv /var/www/html

# Allow HTTP traffic
firewall-cmd --permanent --add-service=http
firewall-cmd --reload

systemctl restart httpd

echo "WordPress application server configured."
echo "Database Host: $DB_HOST"
echo "Database Name: $DB_NAME"
echo "Database User: $DB_USER"
echo "Complete WordPress configuration through the browser."
