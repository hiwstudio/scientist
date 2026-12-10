#!/usr/bin/env bash
# Scaffold a new Scientist project. Usage: ./new-project.sh <kebab-case-name>
# Creates projects/<name>/ and copies every template from templates/ into it.
# Bash counterpart of new-project.ps1 — keep the two in sync.
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ $# -lt 1 ]; then
  echo "Usage: ./new-project.sh <kebab-case-name>" >&2
  exit 1
fi

NAME="$1"
DEST="$HERE/projects/$NAME"

if [ -e "$DEST" ]; then
  echo "Project '$NAME' already exists at $DEST" >&2
  exit 1
fi

mkdir -p "$DEST"
cp "$HERE"/templates/*.md "$DEST"/

echo "Created project: projects/$NAME/"
echo "Now fill in 01-research-brief.md and run the loop per SCIENTIST.md."
