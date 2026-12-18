#!/usr/bin/env bash
# Step 3: start the stack with docker compose.
# This matches the recording:
#   docker compose up -d
#   LISTMONK_ADMIN_USER=admin LISTMONK_ADMIN_PASSWORD=... docker compose up -d
#
#   ./03-start-stack.sh --check   validate the compose file only
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$here/config.env"

say() { printf '\n==> %s\n' "$*"; }
fail() { printf '\nERROR: %s\n' "$*" >&2; exit 1; }

[ -f "$COMPOSE_FILE" ] || fail "Compose file not found: $COMPOSE_FILE
Run ./02-fetch-compose.sh first."

cd "$CONTAINER_DIR"

check_only=0
if [ "${1:-}" = "--check" ]; then
	check_only=1
fi

say "Validating the compose file"
docker compose -f "$COMPOSE_FILE" config >/dev/null
say "Compose file is valid"

if [ "$check_only" -eq 1 ]; then
	say "Check only: not starting the containers"
	exit 0
fi

# Admin user is created on the first run when these env vars are set.
if [ -z "${LISTMONK_ADMIN_USER:-}" ]; then
	export LISTMONK_ADMIN_USER="${LISTMONK_ADMIN_USER:-admin}"
fi
if [ -z "${LISTMONK_ADMIN_PASSWORD:-}" ]; then
	export LISTMONK_ADMIN_PASSWORD="${LISTMONK_ADMIN_PASSWORD:-changeme}"
	say "LISTMONK_ADMIN_PASSWORD not set; using default 'changeme' (change it!)"
fi

say "Starting the listmonk stack"
docker compose -f "$COMPOSE_FILE" up -d

say "Waiting for the app on port $APP_PORT"
for i in $(seq 1 60); do
	if curl -fsS "http://localhost:$APP_PORT" >/dev/null 2>&1; then
		say "App is up: http://localhost:$APP_PORT"
		exit 0
	fi
	sleep 2
done

fail "App did not become ready within 2 minutes. Check ./91-logs.sh"
