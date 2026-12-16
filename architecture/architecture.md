# Multi-Tier Linux Infrastructure Architecture

```mermaid
flowchart TD
    U["User / Web Browser"]

    subgraph INFRA["Linux Multi-Tier Infrastructure"]
        APP["Application Server<br/>192.168.1.20<br/>Apache | PHP | WordPress"]
        DB["Database Server<br/>192.168.1.10<br/>MariaDB"]
        NFS["Storage Server<br/>192.168.1.30<br/>NFSv4"]

        APP -->|"TCP 3306 - MariaDB"| DB
        APP -->|"TCP 2049 - NFS"| NFS
    end

    U -->|"HTTP - TCP 80"| APP

    classDef app fill:#1565c0,color:#fff,stroke:#0d47a1
    classDef db fill:#2e7d32,color:#fff,stroke:#1b5e20
    classDef storage fill:#ef6c00,color:#fff,stroke:#e65100

    class APP app
    class DB db
    class NFS storage

```

## Security Architecture

- Database access restricted to the application server.
- NFS exports restricted to the application server.
- Host-specific MariaDB user permissions.
- SELinux enforcement and firewalld rich rules.
- Persistent NFS mounting using /etc/fstab.

Note: IP addresses represent the reference lab configuration.
