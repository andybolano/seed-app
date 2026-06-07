#!/usr/bin/env bash
# block-git-writes.sh
# Bloquea operaciones git destructivas desde el root del seed-app.
# El fullstack-orchestrator nunca debe operar git directamente.
# Git lo manejan: version-manager (backend) y el comando /push (frontend).

TOOL_INPUT=$(cat)
COMMAND=$(echo "$TOOL_INPUT" | jq -r '.command // ""' 2>/dev/null || echo "")

if echo "$COMMAND" | grep -qE "(^|;|&&|\|\|)\s*git\s+(commit|push|reset|clean|rebase|merge)"; then
  echo "" >&2
  echo "┌──────────────────────────────────────────────────────┐" >&2
  echo "│  ⛔  Operación git bloqueada en el root              │" >&2
  echo "│                                                      │" >&2
  echo "│  El fullstack-orchestrator no opera git directamente.│" >&2
  echo "│                                                      │" >&2
  echo "│  Backend → delegar a version-manager                 │" >&2
  echo "│  Frontend → delegar al comando /push                 │" >&2
  echo "└──────────────────────────────────────────────────────┘" >&2
  echo "" >&2
  exit 2
fi

exit 0
