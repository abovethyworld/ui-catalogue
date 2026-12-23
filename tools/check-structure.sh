#!/usr/bin/env bash
# check-structure.sh — structure guard for this repository's root.
#
# Fails (exit 1) and names any root entry that is not on the allowed list.
# The allowed list is every root entry present when the guard was added,
# plus FEATURES.md and tools (our additions), plus .git (present in any
# working clone but not listed by the GitHub contents API).
#
# Usage: bash tools/check-structure.sh

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

ALLOWED=(
  ".claude"
  ".git"
  ".gitignore"
  "AGENTS.md"
  "CLAUDE.md"
  "FEATURES.md"
  "LICENSE"
  "README.md"
  "catalogue"
  "creators"
  "data"
  "gallery"
  "index.html"
  "llms.txt"
  "media"
  "output"
  "raw"
  "scripts"
  "tags"
  "tools"
)

is_allowed() {
  local entry="$1"
  local allowed
  for allowed in "${ALLOWED[@]}"; do
    if [ "$entry" = "$allowed" ]; then
      return 0
    fi
  done
  return 1
}

failures=0

# List root entries, including hidden ones, excluding . and ..
while IFS= read -r entry; do
  if ! is_allowed "$entry"; then
    echo "FAIL: unexpected root entry: $entry"
    failures=$((failures + 1))
  fi
done <<EOF
$(ls -A "$REPO_ROOT")
EOF

if [ "$failures" -ne 0 ]; then
  echo "Structure check FAILED: $failures unexpected root entr$( [ "$failures" -eq 1 ] && echo y || echo ies )."
  echo "Move new content into an existing directory, or add its root entry to ALLOWED in tools/check-structure.sh."
  exit 1
fi

echo "Structure check passed: all root entries are on the allowed list."
exit 0
