# Linux Security Audit Toolkit (`linux-sec-audit`)

A lightweight, dependency-free Bash script designed for cybersecurity students, sysadmins, and home-lab enthusiasts to quickly audit Linux environments (Debian/Ubuntu) for common misconfigurations and attack surfaces.

## Features
- **Network Surface Inspection:** Lists active listening TCP/UDP ports and associated processes.
- **SSH Hardening Check:** Verifies `PermitRootLogin` and `PasswordAuthentication` directives.
- **File Permission Audit:** Scans `/etc` for world-writable files that could lead to privilege escalation.
- **Authentication Logs:** Summarizes recent failed login attempts.

## Usage

1. Clone the repository:
   ```bash
   git clone [https://github.com/TU_USUARIO/linux-sec-audit.git](https://github.com/TU_USUARIO/linux-sec-audit.git)
   cd linux-sec-audit# cybersec-lab-toolkit
Lightweight Bash toolkit for basic Linux security auditing, port inspection, and hardening checks.
