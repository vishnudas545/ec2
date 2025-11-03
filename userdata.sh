#!/bin/bash
# Update packages
yum update -y

# Install Apache and PHP
yum install -y httpd php mysql


# Modify SSH config to set ClientAliveInterval
echo "ClientAliveInterval 60" >> /etc/ssh/sshd_config
systemctl restart sshd.service

