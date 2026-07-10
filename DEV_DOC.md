# DEV_DOC.md - Developer Documentation

This document is a technical guide for system engineers to maintain the infrastructure.

## 1. Setup Environment
* **Prerequisites**: Docker & Docker Compose V2, GNU Make, OpenSSL.
* **Configuration (.env)**: Create `srcs/.env` with `SQL_DATABASE`, `SQL_USER`, `SQL_PASSWORD`, `DOMAIN_NAME`.
* **Secrets Setup**: Create a `secrets/` directory with `db_password.txt`, etc.

## 2. Build and Launch
The `Makefile` automates the build pipeline:
* **Build Flow**: `setup` -> `secrets` -> `docker compose up`.
* **Networking**: Containers communicate via service names through a custom bridge network.

## 3. Container & Volume Management
* **Access Container Shell**: `docker exec -it <container_name> /bin/sh`.
* **Verify Volumes**: Use `docker volume ls` to confirm `wp_data` and `db_data`.
* **Inspect Network**: Use `docker network inspect <network_name>`.

## 4. Data Storage and Persistence
* **Storage Location**: Data is stored in the host's `/home/$(USER)/data` directory.
    * MariaDB: `/home/$(USER)/data/mariadb`
    * WordPress: `/home/$(USER)/data/wordpress`
* **Persistence Mechanism**: We use `bind mount` to synchronize host directories with container paths.