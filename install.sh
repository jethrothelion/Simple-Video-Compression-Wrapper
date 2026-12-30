#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

if command -v compress >/dev/null; then
  echo "Error: a command named 'compress' already exists: $(command -v compress)" >&2
  exit 1
fi

if [[ ! -d ~/.local/bin ]]; then
  echo "Error: can't find bin folder: ~/.local/bin" >&2
  exit 1
fi

chmod +x compress
mv compress ~/.local/bin/
echo "Installed: ~/.local/bin/compress"
