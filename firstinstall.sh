#!/bin/bash
apt update
dpkg-reconfigure locales
locale-gen
dpkg-reconfigure tzdata
ls -l /etc/localtime
apt install ufw
ufw enable
ufw default deny incoming
ufw default allow outgoing
ufw allow ssh
apt install fail2ban
touch /etc/fail2ban/jail.local
echo "[DEFAULT]" > /etc/fail2ban/jail.local
echo "bantime = 86400" >> /etc/fail2ban/jail.local
echo "findtime = 1800" >> /etc/fail2ban/jail.local
echo "maxretry = 3" >> /etc/fail2ban/jail.local
echo "" >> /etc/fail2ban/jail.local
echo "[sshd]" >> /etc/fail2ban/jail.local
echo "enabled = true" >> /etc/fail2ban/jail.local
echo "backend = systemd" >> /etc/fail2ban/jail.local
systemctl restart fail2ban
