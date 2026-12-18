#!/usr/bin/env bash
# Step 4: create (or recreate) the admin user.
#
# listmonk creates the super admin automatically on the first run when
# LISTMONK_ADMIN_USER and LISTMONK_ADMIN_PASSWORD are set. If you skipped them,
# open http://localhost:9000 and finish the setup wizard in the browser.
#
# Usage:
#   ./04-create-admin.sh                 # prints the instructions
#   ./04-create-admin.sh admin 'secret'  # restarts the stack with these creds
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$here/config.env"

say() { printf '\n==> %s\n' "$*"; }

if [ "$#" -ge 2 ]; then
	export LISTMONK_ADMIN_USER="$1"
	export LISTMONK_ADMIN_PASSWORD="$2"
	say "Restarting the stack with admin user '$LISTMONK_ADMIN_USER'"
	docker compose -f "$COMPOSE_FILE" down
	docker compose -f "$COMPOSE_FILE" up -d
	say "Done. Log in at http://localhost:$APP_PORT with $LISTMONK_ADMIN_USER"
	exit 0
fi

cat <<MSG
listmonk does not need a separate admin-creation command.

The admin user is created on the first start when these env vars are set:
  LISTMONK_ADMIN_USER
  LISTMONK_ADMIN_PASSWORD

Examples:
  LISTMONK_ADMIN_USER=admin LISTMONK_ADMIN_PASSWORD='YourStrongPassword' ./03-start-stack.sh
  ./04-create-admin.sh admin 'YourStrongPassword'

Or set them in a .env file next to docker-compose.yml and run docker compose up -d.
After that, open http://localhost:$APP_PORT and log in.
MSG
