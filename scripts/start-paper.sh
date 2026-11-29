#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/../server/runtime"
if [[ ! -f paper.jar ]]; then
  echo "paper.jar not found. Run scripts/setup-paper.sh first." >&2
  exit 1
fi

if [[ ! -f eula.txt ]]; then
  echo "eula.txt not found. Start Paper once, review the Minecraft EULA, and accept it manually only if you agree." >&2
  java -Xms2G -Xmx4G -jar paper.jar --nogui || true
  if [[ ! -f eula.txt ]]; then
    echo "Paper did not create eula.txt. Check Java and Paper output." >&2
    exit 1
  fi
  echo "Review server/runtime/eula.txt. This script will not accept the EULA for you."
  exit 0
fi

grep -qx 'eula=true' eula.txt || {
  echo "EULA is not accepted. Review the terms and edit eula.txt yourself if you agree." >&2
  exit 1
}

exec java -Xms2G -Xmx4G -jar paper.jar --nogui
