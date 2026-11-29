#!/usr/bin/env bash
set -euo pipefail

# Prepare the INFINITY NETWORK Paper server with Java cross-version support
# and Java/Bedrock crossplay.
# Usage: MC_VERSION=26.3 bash scripts/setup-paper.sh
# Requires Linux, curl, jq, and Java 25 for Minecraft 26.3.

MC_VERSION="${MC_VERSION:-26.3}"

for cmd in curl jq; do
  command -v "$cmd" >/dev/null 2>&1 || { echo "Missing dependency: $cmd" >&2; exit 1; }
done

if ! java -version 2>&1 | grep -q '25'; then
  echo "Minecraft 26.3 requires Java 25. Install Java 25 before starting Paper." >&2
  exit 1
fi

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

echo "Downloading GeyserMC and Floodgate for Java/Bedrock crossplay..."
curl -fL "https://download.geysermc.org/v2/projects/geyser/versions/latest/builds/latest/downloads/spigot" -o plugins/Geyser-Spigot.jar
curl -fL "https://download.geysermc.org/v2/projects/floodgate/versions/latest/builds/latest/downloads/spigot" -o plugins/floodgate-spigot.jar

echo "Downloading ViaVersion and ViaBackwards for Java client compatibility..."
curl -fL "https://hangar.papermc.io/api/v1/projects/ViaVersion/versions/5.12.3/PAPER/download" -o plugins/ViaVersion.jar
curl -fL "https://hangar.papermc.io/api/v1/projects/ViaVersion/ViaBackwards/versions/5.12.3/PAPER/download" -o plugins/ViaBackwards.jar

echo
echo "Files prepared in server/runtime."
echo "Default target: Paper $MC_VERSION; Java 25 is required for Minecraft 26.3."
echo "ViaVersion + ViaBackwards provide compatibility for older/newer Java clients."
echo "Geyser currently supports Bedrock 26.40-26.66; configure its UDP listener and network port."
echo "Next: review the Minecraft EULA, then start Paper with: bash scripts/start-paper.sh"
echo "Do not expose the server until server.properties and firewall/network settings are configured."
