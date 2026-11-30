# Зертханалық жұмыс №13 — Операциялық жүйелердің қауіпсіздігі мен қолжетімділігін қамтамасыз ету

**Мақсаты:** Linux жүйесінде қауіпсіздік шараларын қолдану, қолданушы құқықтарын басқару, логтарды талдау, желілік шабуылдардан қорғау және сервер қауіпсіздігін күшейту.

## 1-тапсырма. Қолданушы рұқсаттарын басқару

```bash
sudo useradd devuser
sudo groupadd devgroup
sudo usermod -aG devgroup devuser
sudo touch /home/dev_data.txt
sudo chown :devgroup /home/dev_data.txt
sudo chmod 640 /home/dev_data.txt
ls -l /home/dev_data.txt
```

`640`: файл иесі оқиды/жазады, топ тек оқиды, басқа қолданушыларда рұқсат жоқ.

## 2-тапсырма. Жүйелік журналдарды талдау

```bash
last -n 20
sudo grep "Failed password" /var/log/auth.log
sudo grep "Accepted" /var/log/auth.log
```

Егер `auth.log` жоқ болса, журналды systemd арқылы тексер:

```bash
sudo journalctl -u ssh --no-pager
```

## 3-тапсырма. Fail2Ban

```bash
sudo apt update
sudo apt install fail2ban -y
sudo cp /etc/fail2ban/jail.conf /etc/fail2ban/jail.local
```

`/etc/fail2ban/jail.local` ішіндегі `[sshd]` бөлімінде:

```ini
[sshd]
enabled = true
bantime = 600
maxretry = 3
```

Қызметті қосып, тексер:

```bash
sudo systemctl enable --now fail2ban
sudo systemctl restart fail2ban
sudo fail2ban-client status sshd
```

## 4-тапсырма. UFW Firewall

```bash
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw enable
sudo ufw status verbose
```

## 5-тапсырма. SSH қауіпсіздігі

`/etc/ssh/sshd_config` файлына (немесе параметрлерін өзгертіп) енгіз:

```ini
PermitRootLogin no
Port 2222
```

Жаңа портқа Firewall рұқсатын беріп, конфигурацияны тексер:

```bash
sudo ufw allow 2222/tcp
sudo sshd -t
sudo systemctl restart ssh
sudo systemctl status ssh
```

> Ескерту: SSH арқылы қашықтан қосылған болсаңыз, жаңа портқа қосылым тексерілмей, ескі сессияны жаппаңыз. Бұл тапсырманы локалды виртуалды машинада орындаған ыңғайлы.

## Қорытынды

Зертханалық жұмыста Linux жүйесіндегі қолданушы мен топ құқықтары, файл рұқсаттары, жүйелік логтарды талдау, Fail2Ban, UFW және SSH қауіпсіздік параметрлері қарастырылды. Нәтижесінде операциялық жүйенің қауіпсіздігін күшейту әдістері меңгерілді.
