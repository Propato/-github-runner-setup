#!/bin/bash

set -a
source ./.env
set +a

export DOCKER_GID=$(getent group docker | cut -d: -f3)
docker compose --project-name $NAME build --no-cache
docker compose --project-name $NAME up -d
docker compose --project-name $NAME logs -f

