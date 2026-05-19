#!/bin/bash
# Script para instalar Apache no Amazon Linux 2023
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd
echo "<h1>Servidor Web criado via User Data no Amazon EC2</h1>" > /var/www/html/index.html
