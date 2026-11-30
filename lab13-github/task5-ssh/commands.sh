#!/usr/bin/env bash
sudo ufw allow 2222/tcp
sudo sshd -t
sudo systemctl restart ssh
sudo systemctl status ssh
