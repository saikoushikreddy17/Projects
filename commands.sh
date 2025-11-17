#!/bin/bash

# Step 1: Root Permissions
chmod 700 /root
chown root:root /root

# Step 2: Secure Folder
mkdir /root/secure_files
chmod 600 /root/secure_files/*

# Step 3: Encryption
gpg -c important_data.txt
openssl enc -aes-256-cbc -in important_data.txt -out important_data.enc

# Step 4: Firewall
ufw enable
ufw allow ssh
ufw deny 80
ufw deny 443

# Step 5: Fail2Ban
apt install fail2ban -y
systemctl enable fail2ban

# Step 6: Log Monitoring
tail -f /var/log/auth.log