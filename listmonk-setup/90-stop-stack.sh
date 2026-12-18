#!/usr/bin/env bash
# Stop the stack. --wipe also deletes the database volume.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$here/config.env"

say() { printf '\n==> %s\n' "$*"; }

if [ "${1:-}" = "--wipe" ]; then
	say "Stopping and removing volumes"
	docker compose -f "$COMPOSE_FILE" down -v
	say "Stack stopped and data wiped"
else
	say "Stopping the stack (data is kept)"
	docker compose -f "$COMPOSE_FILE" down
	say "Stack stopped"
fi
