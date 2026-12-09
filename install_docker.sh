#!/bin/bash
set -e
curl -fsSl https://get.docker.com | sh
printf '#!/bin/sh\nexec docker compose "$@"\n' > /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose
docker --version && docker compose version
