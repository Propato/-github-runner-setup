#!/bin/bash

# export DOCKER_GID=$(getent group docker | cut -d: -f3)
docker compose down --rmi 'all' -v