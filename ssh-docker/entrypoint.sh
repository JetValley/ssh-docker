#!/bin/sh
set -e

if [ -z "$ALUMNO_PASSWORD" ]; then
  echo "ERROR: define la contraseña con -e ALUMNO_PASSWORD=TuClave" >&2
  exit 1
fi

# Asigna la contraseña al usuario alumno
echo "alumno:${ALUMNO_PASSWORD}" | chpasswd

echo "Servidor SSH listo. Conectate con: ssh alumno@127.0.0.1"

# Inicia sshd en primer plano para que el contenedor siga vivo
exec /usr/sbin/sshd -D -e
