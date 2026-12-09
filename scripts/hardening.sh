#!/bin/bash
#Apagamos servicio SSH por seguridad ya que en este caso usamos SSM. 
#El SG bloquea el puerto 22 pero apagamos el servicio SSH para tener defense en profundida  
#disable es el comando para que sshd no arranque el servico al reinciar la instancia y --now para hacerlo ahora
systemctl disable --now sshd
#actualicacion de paquetes y parches de seguridad
dnf upgrade -y