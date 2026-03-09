#!/usr/bin/env bash
echo "Installing Apache and setting it up..."

# Fix para CentOS 7 EOL - redireciona para o vault
sed -i 's/mirrorlist/#mirrorlist/g' /etc/yum.repos.d/CentOS-*.repo
sed -i 's|#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-*.repo

yum install -y httpd
if [ $? -ne 0 ]; then
  echo "ERRO: Falha ao instalar o httpd!"
  exit 1
fi
echo "Yum passed!"

cp -r /vagrant/html/* /var/www/html/

systemctl enable httpd
service httpd start