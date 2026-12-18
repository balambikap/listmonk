#!/usr/bin/env bash
# Step 2: download the official listmonk docker-compose.yml.
# This matches the recording: curl -LO https://github.com/knadh/listmonk/raw/master/docker-compose.yml
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$here/config.env"

say() { printf '\n==> %s\n' "$*"; }

mkdir -p "$LISTMONK_HOME"

if [ -f "$COMPOSE_FILE" ]; then
	say "Compose file already exists in $LISTMONK_HOME, skipping download"
else
	say "Downloading docker-compose.yml from $COMPOSE_URL"
	curl -fL "$COMPOSE_URL" -o "$COMPOSE_FILE"
fi

say "Compose file is ready: $COMPOSE_FILE"
