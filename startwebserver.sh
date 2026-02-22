#!/bin/bash

echo "Atualizando o servidor"
apt-get update
apt-get upgrade -y

echo "baixando o apache"
apt-get install apache2 -y

echo "baixando o unzip"
apt-get install unzip -y

echo "Baixando o diretório do github"
wget -P /tmp https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip
cd /tmp
unzip main.zip
cd linux-site-dio-main
cp -R * /var/www/html/

