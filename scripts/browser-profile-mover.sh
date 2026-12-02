SRC_BASE="$HOME/.config/BraveSoftware/Brave-Origin"
DEST_BASE="$HOME/.config/net.imput.helium"

# Adjust the destination folder names on the right if Helium numbered yours differently (e.g., Profile 2, Profile 3, Profile 4, Profile 5, Profile 6)
declare -A MAP=(
  ["Default"]="Default"
  ["Profile 1"]="Profile 1"
  ["Profile 2"]="Profile 2"
  ["Profile 3"]="Profile 3"
  ["Profile 4"]="Profile 4"
  ["Profile 5"]="Profile 5"
)

for src_p in "${!MAP[@]}"; do
  dest_p="${MAP[$src_p]}"
  SRC="$SRC_BASE/$src_p"
  DEST="$DEST_BASE/$dest_p"

  if [ -d "$SRC" ] && [ -d "$DEST" ]; then
    echo "Migrating $src_p -> $dest_p..."
    cp -f "$SRC/Bookmarks" "$SRC/Favicons" "$SRC/History" "$SRC/Top Sites" "$DEST/" 2>/dev/null
    cp -rf "$SRC/Extensions" "$SRC/Local Extension Settings" "$SRC/Extension State" "$DEST/" 2>/dev/null
  fi
done