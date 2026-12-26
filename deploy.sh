#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

git pull --ff-only
# Builds first, so a failed build leaves the old containers running
docker compose -f docker-compose.prod.yml up -d --build --remove-orphans
