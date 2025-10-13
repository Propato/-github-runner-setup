#!/bin/bash

# export DOCKER_GID=$(getent group docker | cut -d: -f3)
docker compose build --no-cache
docker compose up -d
docker compose logs -f

