#!/usr/bin/env bash
# Scaffold a new PMIS project repo by copying the canonical templates.
# Usage: ./scripts/new-project.sh /path/to/new-project-repo
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 /path/to/new-project-repo" >&2
  exit 1
fi

TARGET="$1"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES="$(cd "$SCRIPT_DIR/.." && pwd)/templates"

if [[ ! -d "$TEMPLATES" ]]; then
  echo "Error: templates/ not found at $TEMPLATES" >&2
  exit 1
fi

if [[ -e "$TARGET" && -n "$(ls -A "$TARGET" 2>/dev/null)" ]]; then
  echo "Error: target '$TARGET' exists and is not empty" >&2
  exit 1
fi

mkdir -p "$TARGET"
cp -R "$TEMPLATES"/. "$TARGET"/

echo "Scaffolded new project at: $TARGET"
echo "Next: fill in project-plan.md frontmatter, then start populating artifacts."
echo "See STRUCTURE.md for conventions."
