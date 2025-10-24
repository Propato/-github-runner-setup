#!/bin/bash

set -a
source ./.env
set +a

export DOCKER_GID=$(getent group docker | cut -d: -f3)
docker exec -it dev_runner_container bash -c "./config.sh remove --token '$TOKEN'"
docker compose --project-name $NAME down --rmi 'all' -v
rm -rf ./config