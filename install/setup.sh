#!/usr/bin/env bash
# Installazione di lab-tools su Linux (Ubuntu/Debian) o macOS.
# Uso:
#   bash install/setup.sh            # Python + R + Quarto
#   bash install/setup.sh --python   # solo ambiente Python
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOLO_PYTHON=0
[[ "${1:-}" == "--python" ]] && SOLO_PYTHON=1

echo "== Ambiente Python (.venv) =="
if command -v uv >/dev/null 2>&1; then
  [[ -d "$ROOT/.venv" ]] || uv venv "$ROOT/.venv" --python 3.11 -q
  uv pip install --python "$ROOT/.venv/bin/python" -q -r "$ROOT/requirements.txt"
else
  [[ -d "$ROOT/.venv" ]] || python3 -m venv "$ROOT/.venv"
  "$ROOT/.venv/bin/pip" install -q -r "$ROOT/requirements.txt"
fi
[[ $SOLO_PYTHON -eq 1 ]] && exit 0

SUDO=""; [[ $EUID -ne 0 ]] && SUDO="sudo"

echo "== R =="
if ! command -v Rscript >/dev/null 2>&1; then
  if command -v apt-get >/dev/null 2>&1; then
    $SUDO apt-get update -qq
    $SUDO apt-get install -y -qq --no-install-recommends r-base-core r-base-dev \
      libcurl4-openssl-dev libssl-dev libxml2-dev libnetcdf-dev
  else
    echo "Installare R da https://cran.r-project.org e rilanciare lo script." >&2; exit 1
  fi
fi
Rscript "$ROOT/install/install_R.R" || echo "ATTENZIONE: alcuni pacchetti R non installati (vedi tabella sopra)." >&2

echo "== Quarto =="
if ! command -v quarto >/dev/null 2>&1 && command -v dpkg >/dev/null 2>&1; then
  V=$(git ls-remote --tags --refs https://github.com/quarto-dev/quarto-cli.git 'v1.*' \
      | awk -F/v '{print $NF}' | grep -E '^[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -1)
  TMP=$(mktemp -d)
  curl -fsSL -o "$TMP/quarto.deb" \
    "https://github.com/quarto-dev/quarto-cli/releases/download/v$V/quarto-$V-linux-amd64.deb"
  $SUDO dpkg -i "$TMP/quarto.deb"
  rm -rf "$TMP"
fi

echo "== Verifica =="
"$ROOT/.venv/bin/python" "$ROOT/install/verifica.py"
