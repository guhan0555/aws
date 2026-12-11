#!/bin/bash
# Runs once at first boot (Amazon Linux 2023)
dnf install -y nginx
echo "<h1>Hello from EC2 - AWS hands-on lab</h1>" > /usr/share/nginx/html/index.html
systemctl enable --now nginx
