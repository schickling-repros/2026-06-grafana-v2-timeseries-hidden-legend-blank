#!/usr/bin/env bash
set -euo pipefail

docker compose up -d
./scripts/import-dashboard.sh
