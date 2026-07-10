# USER_DOC.md - User Documentation

This document is a guide for users and administrators managing the Inception service.

## 1. Provided Services
This infrastructure provides three core services:
* **Web Server (Nginx)**: Handles external requests via secure TLS connections and forwards requests to WordPress.
* **Content Management System (WordPress)**: Provides the content management environment via PHP-FPM.
* **Database (MariaDB)**: A relational database that securely stores all site data.

## 2. Start and Stop the Project
Project control is performed via the `Makefile`:
* **Start Project**: Run `make`.
* **Stop Project**: Run `make down`.
* **Full Reset**: Run `make fclean` (deletes all data and images).

## 3. Accessing Services
Access the following addresses in your host OS browser:
* **Website**: `https://yokoh.42.fr`
* **Admin Panel**: `https://yokoh.42.fr/wp-admin`
> **Note**: Since a self-signed certificate is used, you must click "Advanced" -> "Proceed" in your browser.

## 4. Locate and Manage Credentials
All sensitive information is managed via Docker Secrets:
* **Location**: Found as text files in the `secrets/` directory at the project root.
* **Management**: To change passwords, run `make down`, modify the files in `secrets/`, and then run `make`.

## 5. Service Health Check
1. **Container Status**: Run `docker ps`. The status for nginx, wordpress, and mariadb should be `Up`.
2. **Check Logs**: Run `docker compose -f ./srcs/docker-compose.yml logs -f`.
3. **Site Access**: Verify the WordPress main screen is displayed at the domain.