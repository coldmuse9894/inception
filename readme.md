# Inception

*This project has been created as part of the 42 curriculum by yokoh.*

## Description
This project aims to build an interconnected multi-container infrastructure using Docker. Nginx (TLS only), WordPress (PHP-FPM), and MariaDB each run in an independent Alpine Linux 3.22 environment. Specifically, we have implemented service-specific accounts and dynamic control of system port permissions to optimize performance and strengthen security.

## Design Choices
* **Alpine Linux 3.22**: We used a minimal OS to reduce image size and minimize the attack surface.
* **Docker Secrets**: Sensitive information, such as database passwords, is managed through an in-memory file system rather than environment variables to prevent leakage.

## Technical Comparisons
* **Virtual Machines vs. Docker**: VMs virtualize the entire OS, which is heavy. Docker shares the host kernel and isolates at the process level, offering superior efficiency.
* **Secrets vs. Environment Variables**: Secrets are mounted only at runtime in `/run/secrets`, providing much better security than environment variables.
* **Docker Network vs. Host Network**: Docker Network creates an independent bridge network and supports DNS-based communication.
* **Docker Volumes vs. Bind Mounts**: Docker Volumes are managed directly by Docker, ensuring better data portability and performance.

## Instructions
1. Register `127.0.0.1 yokoh.42.fr` in the host's `/etc/hosts` file.
2. Run the `make` command. (A one-time `sudo` password may be required for port permissions.)
3. Access `https://yokoh.42.fr` in your web browser.

## Resources
* [Docker Official Documentation](https://docs.docker.com/)
* [Alpine Linux Package Repository](https://pkgs.alpinelinux.org/packages)
* **AI Usage**: Gemini (AI) was utilized as a Thought Partner for infrastructure design review and troubleshooting.