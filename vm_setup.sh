#!/bin/bash

# システムの更新
sudo apt update && sudo apt upgrade -y

# 必要なパッケージのインストール
sudo apt install -y \
    docker.io \
    docker-compose-v2 \
    nginx \
    certbot \
    python3-certbot-nginx \
    fail2ban \
    ufw \
    unattended-upgrades \
    logrotate

# Docker の設定
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER

# ファイアウォールの設定
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable

# 自動セキュリティ更新の有効化
echo 'Unattended-Upgrade::Automatic-Reboot "false";' | sudo tee -a /etc/apt/apt.conf.d/50unattended-upgrades

# Fail2Ban の設定
sudo systemctl enable fail2ban
sudo systemctl start fail2ban

# Azure CLI のインストール
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

# Docker のセキュリティ設定
sudo mkdir -p /etc/docker
echo '{
  "log-driver": "json-file",
  "log-opts": {
    "max-size": "10m",
    "max-file": "3"
  },
  "live-restore": true,
  "userland-proxy": false,
  "no-new-privileges": true
}' | sudo tee /etc/docker/daemon.json

sudo systemctl restart docker

echo "VM セキュリティ設定が完了しました"
