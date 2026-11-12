#!/bin/bash
# Generate a self-signed TLS certificate and htpasswd file for the registry.
# Usage: ./scripts/init.sh <registry_host_or_ip> <user>
set -euo pipefail

HOST=${1:?Usage: $0 <registry_host_or_ip> <user>}
USER_NAME=${2:?Usage: $0 <registry_host_or_ip> <user>}
cd "$(dirname "$0")/.."

mkdir -p certs auth

if [[ $HOST =~ ^[0-9.]+$ ]]; then SAN="IP:$HOST"; else SAN="DNS:$HOST"; fi

openssl req -x509 -newkey rsa:4096 -nodes -sha256 -days 365 \
  -keyout certs/registry.key -out certs/registry.crt \
  -subj "/CN=$HOST" -addext "subjectAltName=$SAN"
chmod 600 certs/registry.key

read -rsp "Password for $USER_NAME: " PASS; echo
docker run --rm httpd:2.4-alpine htpasswd -Bbn "$USER_NAME" "$PASS" > auth/registry.password

echo
echo "Done. Trust the certificate on Docker clients:"
echo "  sudo mkdir -p /etc/docker/certs.d/$HOST && sudo cp certs/registry.crt /etc/docker/certs.d/$HOST/ca.crt"
