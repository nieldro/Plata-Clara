#!/bin/sh
# Arma BACKEND_URL (si no vino ya completa, p. ej. "http://backend:8000" en docker-compose) a partir de
# BACKEND_HOSTNAME (lo que da Render con "https://" delante) y sustituye la plantilla de nginx antes de arrancar.
set -e

: "${BACKEND_URL:=https://${BACKEND_HOSTNAME:?Define BACKEND_URL o BACKEND_HOSTNAME}}"
export BACKEND_URL

# El header Host que se manda al backend: si se reenvía el Host original (el del frontend), la
# infraestructura de Render no sabe a qué servicio enrutar y responde 508 Loop Detected.
BACKEND_HOST_HEADER="${BACKEND_URL#*://}"
BACKEND_HOST_HEADER="${BACKEND_HOST_HEADER%%/*}"
export BACKEND_HOST_HEADER

envsubst '${BACKEND_URL} ${BACKEND_HOST_HEADER}' < /etc/nginx/templates/default.conf.template > /etc/nginx/conf.d/default.conf

exec nginx -g 'daemon off;'
