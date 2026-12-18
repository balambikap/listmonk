#!/usr/bin/env bash
# Follow the container logs.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$here/config.env"

docker compose -f "$COMPOSE_FILE" logs -f
