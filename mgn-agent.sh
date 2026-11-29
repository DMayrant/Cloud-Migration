#! /bin/bash
set -e 

# Install Nginx Server
echo "Installing Nginx Server..."
cat /etc/os-release 
sudo dnf install -y nginx 
sudo systemctl start nginx
sudo systemctl enable nginx

# MGN Agent install on Source Server
echo "Installing MGN Agent..."
sudo wget -O ./aws-replication-installer-init https://aws-application-migration-service-us-east-1.s3.us-east-1.amazonaws.com/latest/linux/aws-replication-installer-init
sudo chmod +x aws-replication-installer-init; sudo ./aws-replication-installer-init --region us-east-1

sudo systemctl status aws-replication --no-pager