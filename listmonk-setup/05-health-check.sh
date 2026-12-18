#!/usr/bin/env bash
# Step 5: health check. Writes a proof file to evidence/.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=config.env
source "$here/config.env"

say() { printf '\n==> %s\n' "$*"; }
fail() { printf '\nERROR: %s\n' "$*" >&2; exit 1; }

mkdir -p "$EVIDENCE_DIR"
proof="$EVIDENCE_DIR/bringup_evidence.txt"

{
	echo "listmonk health check - $(date)"
	echo "SITE_URL=$SITE_URL  APP_PORT=$APP_PORT"
} > "$proof"

say "1. docker compose ps"
docker compose -f "$COMPOSE_FILE" ps | tee -a "$proof"

say "2. GET / (web page)"
code="$(curl -sS -o /dev/null -w '%{http_code}' "http://localhost:$APP_PORT/" || true)"
echo "HTTP $code" | tee -a "$proof"
[ "$code" = "200" ] || fail "web page did not answer 200 (got $code)"

say "3. GET /api/health (if available)"
curl -sS "http://localhost:$APP_PORT/api/health" 2>/dev/null | tee -a "$proof" || true

say "Proof written to $proof"
