#!/usr/bin/env bash
set -euo pipefail

# Prepare a Paper server with GeyserMC and Floodgate.
# Usage: MC_VERSION=1.xx.x bash scripts/setup-paper.sh
# Run this script from the repository root on a Linux host with curl, jq, and Java installed.

MC_VERSION="${MC_VERSION:-}"
if [[ -z "$MC_VERSION" ]]; then
  echo "Set MC_VERSION first, for example: MC_VERSION=1.xx.x bash scripts/setup-paper.sh" >&2
  exit 1
fi

for cmd in curl jq; do
  command -v "$cmd" >/dev/null 2>&1 || { echo "Missing dependency: $cmd" >&2; exit 1; }
done

mkdir -p server/runtime/plugins
cd server/runtime

echo "Checking Paper builds for Minecraft $MC_VERSION..."
PAPER_JSON="$(curl -fsSL "https://api.papermc.io/v2/projects/paper/versions/$MC_VERSION")"
BUILD="$(printf '%s' "$PAPER_JSON" | jq -r '.builds[-1]')"
if [[ -z "$BUILD" || "$BUILD" == "null" ]]; then
  echo "No Paper build found for Minecraft $MC_VERSION." >&2
  exit 1
fi

BUILD_JSON="$(curl -fsSL "https://api.papermc.io/v2/projects/paper/versions/$MC_VERSION/builds/$BUILD")"
PAPER_FILE="$(printf '%s' "$BUILD_JSON" | jq -r '.downloads.application.name')"
if [[ -z "$PAPER_FILE" || "$PAPER_FILE" == "null" ]]; then
  echo "Could not determine Paper download filename." >&2
  exit 1
fi

curl -fL "https://api.papermc.io/v2/projects/paper/versions/$MC_VERSION/builds/$BUILD/downloads/$PAPER_FILE" -o paper.jar

echo "Downloading official GeyserMC and Floodgate Spigot plugins..."
curl -fL "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/spigot" -o plugins/Geyser-Spigot.jar
curl -fL "https://download.geysermc.org/v2/projects/floodgate/versions/latest/builds/latest/downloads/spigot" -o plugins/floodgate-spigot.jar

echo
echo "Files prepared in server/runtime."
echo "Next: review the Minecraft EULA, then start Paper with: java -Xms2G -Xmx4G -jar paper.jar --nogui"
echo "Do not expose the server until server.properties and firewall/network settings are configured."
