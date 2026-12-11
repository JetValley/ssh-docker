# SSH en un contenedor Docker

**Alumno:** Jethro Ivann Valle Gomez
**Materia:** IDIA221 – Manejo masivo de datos

## Objetivo

Crear un contenedor Linux (Ubuntu 24.04) con un servidor SSH, conectarse desde la computadora con el comando `ssh` y practicar comandos básicos. El contenedor solo es accesible desde la propia computadora (`127.0.0.1`).

## ¿Qué es SSH?

SSH (Secure Shell) es un protocolo que permite conectarse y administrar una computadora o servidor de forma remota y segura, mediante una conexión cifrada (puerto TCP 22).

```
   CLIENTE SSH (Windows / PowerShell)
            |
            |  Conexión cifrada · puerto 22
            v
   SERVIDOR SSH (contenedor Ubuntu 24.04)
```

## Archivos del repositorio

| Archivo | Para qué sirve |
|---|---|
| `Dockerfile` | Crea una imagen Ubuntu 24.04 con `openssh-server` y el usuario `alumno` |
| `entrypoint.sh` | Asigna la contraseña de `alumno` al arrancar e inicia `sshd` |
| `.gitattributes` | Mantiene los saltos de línea de Linux en los scripts |
| `evidencias/` | Capturas de pantalla de la práctica |

---

## Método 1: paso a paso (como en clase)

Crear el contenedor, con el puerto publicado solo en la computadora local:

```powershell
docker run -d --name ubuntu-ssh -p 127.0.0.1:22:22 ubuntu:24.04 sleep infinity
```

Entrar al contenedor como administrador:

```powershell
docker exec -it ubuntu-ssh bash
```

Instalar e iniciar el servidor SSH:

```bash
apt update && apt install -y openssh-server
service ssh start
service ssh status
```

Crear el usuario de práctica:

```bash
useradd -m -s /bin/bash alumno
passwd alumno
```

Desde **otra terminal**, conectarse:

```powershell
ssh alumno@127.0.0.1
```

## Método 2: con el Dockerfile de este repositorio

Construir la imagen:

```powershell
docker build -t ubuntu-ssh-img .
```

Crear el contenedor (cambia la contraseña de práctica):

```powershell
docker run -d --name ubuntu-ssh -p 127.0.0.1:22:22 -e ALUMNO_PASSWORD=ClaveDePractica ubuntu-ssh-img
docker logs ubuntu-ssh
```

Conectarse:

```powershell
ssh alumno@127.0.0.1
```

> Si el puerto 22 de Windows está ocupado, usa `-p 127.0.0.1:2222:22` y conéctate con `ssh -p 2222 alumno@127.0.0.1`.

---

## Comandos practicados dentro de la sesión SSH

```bash
whoami
hostname
pwd
cat /etc/os-release
mkdir practica && cd practica
echo "Hola desde SSH" > saludo.txt
cat saludo.txt
ls -la
exit
```

## Limpieza

```powershell
docker rm -f ubuntu-ssh
ssh-keygen -R 127.0.0.1
```

`ssh-keygen -R` elimina la huella guardada del servidor para evitar el aviso *REMOTE HOST IDENTIFICATION HAS CHANGED* la próxima vez.

---

## Notas de seguridad

- El puerto se publica solo en `127.0.0.1`, así que nadie en la red puede conectarse.
- La contraseña del usuario `alumno` es solo de práctica y no se guarda en el repositorio.
- Solo conectarse a equipos propios o con autorización.
