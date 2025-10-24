#!/bin/bash

set -a
source ./.env
set +a

export DOCKER_GID=$(getent group docker | cut -d: -f3)
docker compose --project-name $NAME down --rmi 'all' -v