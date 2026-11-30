#!/usr/bin/env bash
sudo apt update
sudo apt install fail2ban -y
sudo cp /etc/fail2ban/jail.conf /etc/fail2ban/jail.local
# jail.local ішіндегі [sshd] секциясын jail-sshd.local үлгісімен баптаңыз.
sudo systemctl enable --now fail2ban
sudo systemctl restart fail2ban
sudo fail2ban-client status sshd
