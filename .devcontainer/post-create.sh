#!/usr/bin/env bash
set -euo pipefail

# Virtuelle Umgebung des Projekts aus pyproject.toml / uv.lock auflösen.
uv sync

echo "Python: $(python --version)"
echo "uv:     $(uv --version)"
echo "Falls noch nicht geschehen, .devcontainer/.env mit den echten Workshop-Zugangsdaten befüllen und den Container neu bauen."
