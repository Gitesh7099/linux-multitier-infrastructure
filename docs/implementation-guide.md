# Multi-Tier Linux Infrastructure - Implementation Guide

## 1. Project Objective

Deploy a secure multi-tier Linux infrastructure with
dedicated application, database and NFS storage servers.

## 2. Infrastructure Requirements

| Server | Hostname | Reference IP |
|---|---|---|
| Database | db-server | 192.168.1.10 |
| Application | app-server | 192.168.1.20 |
| Storage | nfs-server | 192.168.1.30 |

Prerequisites:

- Three RHEL or Rocky Linux virtual machines
- Static IP addresses and network connectivity
- Root or sudo access
- SELinux enabled
- Internet access for package installation
- Compatible PHP version for WordPress

## 3. Database Server Configuration

Execute on the database server:

```bash
sudo bash database/mariadb-setup.sh
```

Verify:

```bash
systemctl status mariadb
ss -lntp | grep 3306
firewall-cmd --list-rich-rules
```

## 4. Application Server Configuration

Execute on the application server:

```bash
sudo bash application/wordpress-setup.sh
```

Verify:

```bash
systemctl status httpd
systemctl status php-fpm
curl http://localhost
```

Open http://192.168.1.20 in a browser.

Configure WordPress using:

- Database name: wordpress
- Database user: wpuser
- Database host: 192.168.1.10
- Password: Password configured on the database server

## 5. NFS Storage Server Configuration

Execute on the storage server:

```bash
sudo bash storage/nfs-setup.sh
```

Verify:

```bash
systemctl status nfs-server
exportfs -v
ss -lntp | grep 2049
```

## 6. NFS Client Configuration

Execute on the application server:

```bash
sudo bash application/nfs-client-setup.sh
```

Verify:

```bash
findmnt /var/www/html/wp-content/uploads
df -hT
getsebool httpd_use_nfs
```

Migrate existing upload files before mounting NFS
over the uploads directory.

## 7. Firewall Configuration

Apply the appropriate firewall configuration on each server.

Database server:

```bash
sudo bash security/firewall-rules.sh database
```

Application server:

```bash
sudo bash security/firewall-rules.sh application
```

Storage server:

```bash
sudo bash security/firewall-rules.sh storage
```

Verify active firewall zones and existing rules:

```bash
firewall-cmd --get-active-zones
firewall-cmd --list-all-zones
```

## 8. Security Implementation

- Host-specific MariaDB user permissions
- Database-specific privileges
- Source IP-based firewall restrictions
- Client-specific NFS exports
- NFS root_squash protection
- SELinux access control
- Secure database password input

## 9. End-to-End Verification

| Test | Expected Result |
|---|---|
| WordPress website access | Successful |
| Application to MariaDB | Allowed |
| Unauthorized host to MariaDB | Blocked |
| Application to NFS storage | Allowed |
| Unauthorized host to NFS storage | Blocked |
| WordPress media upload | Stored on NFS |
| NFS mount after reboot | Persistent |

## 10. Troubleshooting

| Issue | Verification |
|---|---|
| Database connection failure | MariaDB status, credentials, firewall |
| Website unavailable | Apache status, HTTP firewall rule |
| NFS mount failure | NFS exports, connectivity, port 2049 |
| Permission denied | Ownership, UID/GID and SELinux |
| Service startup failure | journalctl and systemctl status |

## 11. Implementation Notes

The IP addresses are reference lab values.

Review all scripts and adapt network settings before execution.
Ensure Apache UID/GID matches the NFS directory ownership.

These scripts are reconstructed reference configurations.
They have not been runtime-validated as part of this repository.

Do not execute server configuration scripts on a Kubernetes
control plane or an unrelated production server.

HTTP is used for lab demonstration. Production deployments
require HTTPS, backups, monitoring and additional hardening.
