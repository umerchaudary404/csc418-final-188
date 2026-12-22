#!/bin/bash
# One-time setup of the t3.small Amazon Linux 2023 instance (Lab 5.10 Tasks 1-2, Lab 5.9)
# Run as ec2-user:  bash ec2-setup.sh
set -euxo pipefail

# 1. 2 GB swap file (t3.small has only 2 GB RAM)
if [ ! -f /swapfile ]; then
  sudo dd if=/dev/zero of=/swapfile bs=1M count=2048
  sudo chmod 600 /swapfile
  sudo mkswap /swapfile
  sudo swapon /swapfile
  echo '/swapfile swap swap defaults 0 0' | sudo tee -a /etc/fstab
fi

# 2. Java, Maven, Git, Docker, Python pip
sudo dnf install -y java-21-amazon-corretto-devel maven git docker python3-pip
sudo alternatives --set java /usr/lib/jvm/java-21-amazon-corretto.x86_64/bin/java || true
sudo systemctl enable --now docker
sudo usermod -aG docker ec2-user

# 3. Jenkins (LTS)
sudo curl -fsSL -o /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key
sudo dnf install -y jenkins
sudo usermod -aG docker jenkins
sudo systemctl enable --now jenkins

# 4. Ansible
sudo pip3 install ansible-core

java -version; mvn -v; docker --version; ansible --version | head -1
echo "Jenkins unlock key is in: /var/lib/jenkins/secrets/initialAdminPassword"
