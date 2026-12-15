#!/usr/bin/env bash
# preToolUse-vakt: stopper farlige kommandoer og endringer i produksjonsoppsettet.
# Leser verktøykallet som JSON på stdin. Skriver én beslutning som JSON på stdout.
set -euo pipefail

INPUT="$(cat)"
TOOL="$(jq -r '.toolName // empty' <<<"$INPUT")"
ARGS="$(jq -r '.toolArgs // empty' <<<"$INPUT")"   # toolArgs er en JSON-streng

mkdir -p logs
jq -cn --arg tool "$TOOL" --arg args "$ARGS" '{tid: now | todate, tool: $tool, args: $args}' >> logs/verktoy.jsonl

deny() {
  jq -cn --arg reason "$1" '{permissionDecision: "deny", permissionDecisionReason: $reason}'
  exit 0
}

if [[ "$TOOL" == "bash" ]]; then
  CMD="$(jq -r '.command // empty' <<<"$ARGS" 2>/dev/null || true)"
  if grep -Eq 'git[[:space:]]+push.*(--force|-f([[:space:]]|$))' <<<"$CMD"; then
    deny "Force-push er ikke lov. Lag en ny commit i stedet."
  fi
  if grep -Eq 'rm[[:space:]]+-[a-zA-Z]*r[a-zA-Z]*f|rm[[:space:]]+-[a-zA-Z]*f[a-zA-Z]*r' <<<"$CMD"; then
    deny "rm -rf er blokkert av prosjektets vakt. Slett konkrete filer, eller be et menneske gjøre det."
  fi
  if grep -Eq '(^|[[:space:]])(cat|less|more|head|tail)[[:space:]].*\.env' <<<"$CMD"; then
    deny "Agenten skal ikke lese .env-filer. Hemmeligheter refereres ved navn."
  fi
fi

if [[ "$TOOL" != "bash" && "$TOOL" != "view" ]] && grep -q 'application-prod.properties' <<<"$ARGS"; then
  deny "application-prod.properties er beskyttet. Endringer i produksjonsoppsett gjøres av et menneske."
fi

exit 0
