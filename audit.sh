#!/bin/bash

# Linux Basic Security & Hardening Audit Script
# Author: Claudio
# Description: Quick inspection of open ports, SSH config, SUID binaries, and failed logins.

echo "=========================================="
echo "   LINUX SECURITY AUDIT - QUICK CHECK     "
echo "=========================================="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "Kernel: $(uname -r)"
echo ""

echo "[+] 1. Checking Listening Ports (TCP/UDP)..."
ss -tulnp 2>/dev/null || netstat -tulnp 2>/dev/null
echo ""

echo "[+] 2. Checking SSH Root Login & Password Auth..."
if [ -f /etc/ssh/sshd_config ]; then
    grep -E "^PermitRootLogin|^PasswordAuthentication" /etc/ssh/sshd_config || echo "Default SSH settings active (verify manually)."
else
    echo "SSH config not found."
fi
echo ""

echo "[+] 3. Checking World-Writable Files in /etc..."
find /etc -type f -perm -0002 2>/dev/null
echo ""

echo "[+] 4. Checking Recent Failed Login Attempts..."
if [ -f /var/log/auth.log ]; then
    grep "Failed password" /var/log/auth.log | tail -n 5
else
    echo "No /var/log/auth.log found (check journalctl -u ssh)."
fi
echo ""

echo "=========================================="
echo "   AUDIT COMPLETED                        "
echo "=========================================="
