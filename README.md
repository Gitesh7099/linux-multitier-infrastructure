# Multi-Tier Linux Infrastructure

![Linux](https://img.shields.io/badge/Linux-RHEL%20%7C%20Rocky-red)
![MariaDB](https://img.shields.io/badge/Database-MariaDB-blue)
![WordPress](https://img.shields.io/badge/Application-WordPress-blue)
![NFS](https://img.shields.io/badge/Storage-NFSv4-orange)
![Security](https://img.shields.io/badge/Security-SELinux%20%7C%20firewalld-green)

## Project Overview

A multi-tier Linux infrastructure project featuring dedicated
application, database and NFS storage servers.

The project focuses on Linux system administration,
service configuration, network security, persistent storage
and least-privilege access control.

## Architecture

```mermaid
flowchart TD
    U["User / Web Browser"]
    APP["Application Server<br/>192.168.1.20<br/>Apache + PHP + WordPress"]
    DB["Database Server<br/>192.168.1.10<br/>MariaDB"]
    NFS["Storage Server<br/>192.168.1.30<br/>NFSv4"]

    U -->|"HTTP :80"| APP
    APP -->|"TCP 3306"| DB
    APP -->|"TCP 2049"| NFS

    classDef app fill:#1565c0,color:#fff
    classDef db fill:#2e7d32,color:#fff
    classDef storage fill:#ef6c00,color:#fff

    class APP app
    class DB db
    class NFS storage
```

## Technology Stack

| Category | Technology |
|---|---|
| Operating System | RHEL / Rocky Linux |
| Web Server | Apache HTTP Server |
| Application | WordPress |
| Runtime | PHP, PHP-FPM |
| Database | MariaDB |
| Shared Storage | NFSv4 |
| Security | SELinux, firewalld |
| Automation | Bash |
| Version Control | Git, GitHub |

## Infrastructure Configuration

| Server | Reference IP | Responsibility |
|---|---|---|
| Database | 192.168.1.10 | MariaDB database |
| Application | 192.168.1.20 | WordPress hosting |
| Storage | 192.168.1.30 | Persistent shared storage |

## Key Features

- Dedicated application, database and storage servers
- Remote MariaDB database connectivity
- Persistent NFS storage for WordPress media uploads
- Source IP-based firewall restrictions
- Host-specific database user permissions
- SELinux access control
- Reusable Bash configuration scripts
- Infrastructure documentation and troubleshooting guide

## Security Implementation

| Service | Port | Authorized Source |
|---|---|---|
| HTTP | 80/TCP | Web clients |
| MariaDB | 3306/TCP | Application server |
| NFSv4 | 2049/TCP | Application server |

The reference configuration follows least-privilege
principles using database permissions, firewalld rich
rules, restricted NFS exports and SELinux controls.

## Repository Structure

```text
linux-multitier-infrastructure/
├── architecture/
│   └── architecture.md
├── database/
│   └── mariadb-setup.sh
├── application/
│   ├── wordpress-setup.sh
│   └── nfs-client-setup.sh
├── storage/
│   └── nfs-setup.sh
├── security/
│   └── firewall-rules.sh
├── screenshots/
├── docs/
│   └── implementation-guide.md
├── .gitignore
└── README.md
```

## Deployment Documentation

- [Architecture Diagram](architecture/architecture.md)
- [Implementation Guide](docs/implementation-guide.md)
- [MariaDB Configuration](database/mariadb-setup.sh)
- [WordPress Configuration](application/wordpress-setup.sh)
- [NFS Server Configuration](storage/nfs-setup.sh)
- [NFS Client Configuration](application/nfs-client-setup.sh)
- [Firewall Configuration](security/firewall-rules.sh)

## Key Learnings

- Linux server administration and service management
- Multi-tier infrastructure architecture
- Database and application server integration
- Persistent network-based storage
- Network security and access control
- SELinux troubleshooting
- Bash scripting and infrastructure documentation

## Implementation Status

This repository documents a Linux infrastructure lab
and contains reconstructed reference configuration scripts.

The IP addresses are illustrative. The scripts require
review and runtime validation on dedicated RHEL/Rocky
Linux virtual machines before deployment.

## Author

**Gitesh Deshmukh**

RHCSA Certified | Linux System Administration | DevOps

- [LinkedIn](https://www.linkedin.com/in/gitesh-deshmukh-037b5231b)
- [GitHub](https://github.com/Gitesh7099)
- [Original LinkedIn Project](https://www.linkedin.com/posts/gitesh-deshmukh-037b5231b_multivm-labdatabase-applicationnfs-storage-activity-7476496063668051968-fAgE)
