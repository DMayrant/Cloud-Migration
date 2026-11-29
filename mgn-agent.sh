# ! /bin/bash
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

sudo systemctl list-units --type=service --all --no-pager | grep -Ei 'replicat|mgn'
sudo systemctl list-unit-files --type=service --no-pager | grep -Ei 'replicat|mgn'
sudo pgrep -af 'aws-replication|replication-agent'

sudo systemctl status aws-replication-agent.service --no-pager

# Install nc 
sudo dnf install -y nmap-ncat

# Validate connectivity to MGN Staging Subnet over TCP 1500
# Get new IP address of MGN Staging Subnet
nc -vz -w 5 10.81.90.128 1500