#!/bin/bash

set -a
source ./.env
set +a

docker exec -it github_runner_container bash -c "./config.sh remove --token '$TOKEN'"
docker compose down --rmi 'all' -v
rm -rf ./config