# Imagen del servicio SMTP vulnerable para las practicas de SSI
FROM debian:bookworm-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends socat \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Binario del profesor y flag de prueba
COPY smtp1.32.bin /app/smtp1.32.bin
RUN chmod +x /app/smtp1.32.bin \
    && mkdir -p /flag \
    && echo 'FLAG{prueba_docker_ssi}' > /flag/flag.txt

EXPOSE 4309

# nofork: socat ejecuta el binario directamente en el proceso de la conexion.
# Asi el fork que hace Meterpreter no se lleva por delante el proceso padre.
CMD ["socat", "TCP-LISTEN:4309,reuseaddr,fork", "EXEC:/app/smtp1.32.bin,nofork"]
