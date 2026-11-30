#!/usr/bin/env bash
# 2-тапсырма: логтарды талдау
last -n 20
sudo grep "Failed password" /var/log/auth.log
sudo grep "Accepted" /var/log/auth.log
# auth.log жоқ болса:
sudo journalctl -u ssh --no-pager
