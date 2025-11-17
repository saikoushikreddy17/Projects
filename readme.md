# Securing the Server Root Folder from Unauthorized Access

This project demonstrates how to secure a Linux server’s root directory using:
- Permission control (chmod, chown)
- Encrypted storage (GPG, OpenSSL)
- Firewall protection (UFW)
- Intrusion prevention (Fail2Ban)
- Real-time log monitoring

---

## 🔐 Features Implemented

### ✔ Strict Permission Control
- chmod 700 /root  
- chown root:root /root

### ✔ Secure Folder for Sensitive Files
- mkdir /root/secure_files  
- chmod 600 /root/secure_files/*

### ✔ Encryption of Files
- gpg -c important_data.txt  
- openssl enc -aes-256-cbc -in important_data.txt -out important_data.enc

### ✔ Firewall Configuration (UFW)
- ufw enable  
- ufw allow ssh  
- ufw deny 80  
- ufw deny 443  

### ✔ Fail2Ban Intrusion Prevention
- Monitors failed login attempts  
- Auto-bans suspicious IPs  

### ✔ Real-Time Log Monitoring
- tail -f /var/log/auth.log  

---

## 🛠 Tools Used

Linux OS  
chmod / chown  
GPG / OpenSSL  
UFW Firewall  
Fail2Ban  
auditd / syslog  

---

## 🚀 How to Run

### 1. Set Root Permissions

sudo chmod 700 /root
sudo chown root:root /root


### 2. Create Secure Folder


sudo mkdir /root/secure_files
sudo chmod 600 /root/secure_files/*


### 3. Encrypt Files


gpg -c important_data.txt
openssl enc -aes-256-cbc -in important_data.txt -out important_data.enc


### 4. Configure Firewall


sudo ufw enable
sudo ufw allow ssh
sudo ufw deny 80
sudo ufw deny 443


### 5. Setup Fail2Ban


sudo apt install fail2ban
sudo systemctl enable fail2ban
sudo fail2ban-client status sshd


### 6. Monitor Logs


sudo tail -f /var/log/auth.log


---
