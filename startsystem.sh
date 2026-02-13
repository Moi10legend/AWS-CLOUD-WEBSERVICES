#!/bin/bash

echo "Criando os diretórios"
mkdir /home/publico
mkdir /home/adm
mkdir /home/ven
mkdir /home/sec

echo "Criando os grupos"

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Mudando os grupos dos diretórios"

chown :GRP_ADM /home/adm
chown :GRP_VEN /home/ven
chown :GRP_SEC /home/sec

echo "Criando os usuários"

useradd carlos -m -s /bin/bash -p (openssl passwd -crypt senha123)
useradd maria -m -s /bin/bash -p (openssl passwd -crypt senha123)
useradd joao -m -s /bin/bash -p (openssl passwd -crypt senha123)
useradd debora -m -s /bin/bash -p (openssl passwd -crypt senha123)
useradd sebastiana -m -s /bin/bash -p (openssl passwd -crypt senha123)
useradd roberto -m -s /bin/bash -p (openssl passwd -crypt senha123)
useradd josefina -m -s /bin/bash -p (openssl passwd -crypt senha123)
useradd amanda -m -s /bin/bash -p (openssl passwd -crypt senha123)
useradd rogerio -m -s /bin/bash -p (openssl passwd -crypt senha123)

usermod -G GRP_ADM carlos
usermod -G GRP_ADM maria
usermod -G GRP_ADM joao
usermod -G GRP_VEN debora
usermod -G GRP_VEN sebastiana
usermod -G GRP_VEN roberto
usermod -G GRP_SEC josefina
usermod -G GRP_SEC amanda
usermod -G GRP_SEC rogerio

echo "Mudando as permissões dos grupos"

chmod 777 /home/publico
chmod 770 /home/adm
chmod 770 /home/ven
chmod 770 /home/sec
