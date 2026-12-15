#!/usr/bin/env bash
# agentStop-kvalitetsport: agenten får ikke avslutte mens testene er røde.
set -uo pipefail

INPUT="$(cat)"
# Har vi allerede sendt agenten tilbake én gang? Da slipper vi den, ellers kan den gå i ring.
if [[ "$(jq -r '.stop_hook_active // false' <<<"$INPUT")" == "true" ]]; then
  exit 0
fi

cd "$(git rev-parse --show-toplevel 2>/dev/null || echo ../..)"
# Finn prosjektet: enten her eller i starter/nettlast.
[[ -f pom.xml ]] || cd starter/nettlast 2>/dev/null || exit 0
# Ingen endringer i koden? Da er det ingenting å sjekke.
git diff --quiet -- src && git diff --cached --quiet -- src && exit 0

if OUTPUT="$(mvn -q -B test 2>&1)"; then
  exit 0
fi

FEIL="$(grep -E '^\[ERROR\]   |Tests run:.*Fail' <<<"$OUTPUT" | head -15)"
jq -cn --arg reason "Testene feiler. Fiks dem før du avslutter:
$FEIL" '{decision: "block", reason: $reason}'
exit 0
