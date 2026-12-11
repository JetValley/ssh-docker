# Servidor SSH en un contenedor Ubuntu
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Instala el servidor SSH y crea la carpeta que necesita sshd
RUN apt-get update \
    && apt-get install -y --no-install-recommends openssh-server \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /run/sshd

# Usuario de práctica (la contraseña se asigna al arrancar, no queda en el repo)
RUN useradd -m -s /bin/bash alumno

COPY entrypoint.sh /entrypoint.sh
# Quita finales de línea de Windows (CRLF) por si acaso
RUN sed -i 's/\r$//' /entrypoint.sh && chmod +x /entrypoint.sh

EXPOSE 22

ENTRYPOINT ["/entrypoint.sh"]
