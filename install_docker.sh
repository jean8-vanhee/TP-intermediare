#!/bin/bash
set -e
apt install -y curl ca-certificates
curl -fsSL https://get.docker.com -o get-docker.sh
curl -fsSl https://get.docker.com | sh
systemctl enable --now docker
printf '#!/bin/sh\nexec docker compose "$@"\n' > /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose
docker --version && docker compose version
