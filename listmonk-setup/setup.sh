#!/usr/bin/env bash
# Quick start: fetch the compose file and start the stack.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$here/config.env"

say() { printf '\n==> %s\n' "$*"; }

if [ "${1:-}" = "--prereqs" ]; then
	"$here/01-prereqs.sh"
fi

"$here/02-fetch-compose.sh"
"$here/03-start-stack.sh"

say "Next steps:"
echo "  $here/04-create-admin.sh admin 'YourStrongPassword'"
echo "  $here/05-health-check.sh"
echo "Then open http://localhost:$APP_PORT in the browser."
