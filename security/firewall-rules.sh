#!/bin/bash

set -euo pipefail

APP_IP="192.168.1.20"
ROLE="${1:-}"
ZONE="${2:-public}"

case "$ROLE" in
    database|application|storage)
        ;;
    *)
        echo "Usage: $0 {database|application|storage} [zone]"
        exit 1
        ;;
esac

systemctl enable --now firewalld

case "$ROLE" in

    database)
        firewall-cmd --permanent --zone="$ZONE" \
        --remove-service=mysql

        firewall-cmd --permanent --zone="$ZONE" \
        --remove-port=3306/tcp

        firewall-cmd --permanent --zone="$ZONE" \
        --add-rich-rule="rule family=ipv4 source address=$APP_IP/32 port port=3306 protocol=tcp accept"
        ;;

    application)
        firewall-cmd --permanent --zone="$ZONE" \
        --add-service=http
        ;;

    storage)
        firewall-cmd --permanent --zone="$ZONE" \
        --remove-service=nfs

        firewall-cmd --permanent --zone="$ZONE" \
        --remove-port=2049/tcp

        firewall-cmd --permanent --zone="$ZONE" \
        --add-rich-rule="rule family=ipv4 source address=$APP_IP/32 port port=2049 protocol=tcp accept"
        ;;

esac

firewall-cmd --reload
firewall-cmd --zone="$ZONE" --list-all

echo "Firewall configured for $ROLE server."
