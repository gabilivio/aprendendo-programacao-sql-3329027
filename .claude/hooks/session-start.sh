#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-.}"

# O curso roda os exercícios (.sql) contra chinook.db com o cliente sqlite3.
# O repositório não tem manifesto de dependências; basta instalar o CLI se faltar.
if ! command -v sqlite3 >/dev/null; then
  apt-get update
  DEBIAN_FRONTEND=noninteractive apt-get install -y sqlite3
fi
