
#!/usr/bin/env bash
set -euo pipefail

# Home Assistant Alarm - Node-RED Flow Sync
# Run from Git Bash on Windows.

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOWNLOADS="$HOME/Downloads"
DEST="$REPO/node-red"

# Download numbers and destination filenames.
NUMBERS=(1 2 3 4 5 6 7 8)

NAMES=(
  "alarm-sensors.json"
  "alarm-arming.json"
  "alarm-engine.json"
  "alarm-notifications.json"
  "alarm-ui.json"
  "alarm-security.json"
  "alarm-housekeeping.json"
  "alarm-chime.json"
)

TEMP="$(mktemp -d)"
trap 'rm -rf "$TEMP"' EXIT

# Prevent accidental use of leftover exports
for file in "$DOWNLOADS"/flows\ \(*\).json; do
    [[ -e "$file" ]] || continue

    filename="$(basename "$file")"

    if [[ "$filename" =~ ^flows\ \(([0-9]+)\)\.json$ ]]; then
        number="${BASH_REMATCH[1]}"

        if (( number > 8 )); then
            echo "WARNING: Unexpected export found: $filename"
            echo "Check Downloads before continuing."
            exit 1
        fi
    fi
done

echo "Checking and formatting Node-RED exports..."

# Validate ALL exports before replacing ANY files.
for i in "${!NUMBERS[@]}"; do
    src="$DOWNLOADS/flows (${NUMBERS[$i]}).json"
    name="${NAMES[$i]}"

    if [[ ! -f "$src" ]]; then
        echo "ERROR: Missing $src"
        exit 1
    fi

    if ! python -m json.tool "$src" > "$TEMP/$name"; then
        echo "ERROR: Invalid JSON in $src"
        exit 1
    fi

    echo "  OK: $src -> $name"
done

echo
echo "Updating repository..."

mkdir -p "$DEST"

for name in "${NAMES[@]}"; do
    cp "$TEMP/$name" "$DEST/$name"
done

echo
echo "Node-RED JSON validation..."
for file in "$DEST"/*.json; do
    python -m json.tool "$file" > /dev/null || exit 1
done
echo "All Node-RED JSON files are valid."

echo
echo "Complete! Updated ${#NAMES[@]} flow files."
echo
git -C "$REPO" status --short
echo
git -C "$REPO" diff --stat -- node-red/

