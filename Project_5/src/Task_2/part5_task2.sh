#!/bin/bash

echo "Создаем группу default_users"
groupadd default_users
useradd -m -g default_users user
echo "Создаем группу secret_users"
groupadd secret_users
useradd -m -g secret_users secret_agent
useradd -m -g secret_users secret_spy
useradd -m -g secret_users secret_boss
echo "Делаем домашние директории доступными друг другу"
chmod 770 /home/secret_*
chgrp -R secret_users /home/secret_*
setfacl -Rdm g:secret_users:rwx /home/secret_*
echo "Даем всем доступ к директории /var"
chmod 777 /var
echo "Устанавливаем пакеты apache2"
apt update -y
apt install apache2 -y
systemctl enable apache2
systemctl status apache2 --no-pager
echo "Ввод команда sudo без пароля для пользователей default_users"
echo "%default_users ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers
chmod 440 /etc/sudoers.d/default_users

