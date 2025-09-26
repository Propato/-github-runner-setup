#!/bin/bash

# docker compose build --no-cache
docker compose build
docker compose up -d

DOCKER_GID=$(getent group docker | cut -d: -f3)
docker exec -it github_runner_container bash -c "sudo groupmod -g $DOCKER_GID docker"
docker exec -it github_runner_container bash -c "sudo usermod -aG docker runner"
