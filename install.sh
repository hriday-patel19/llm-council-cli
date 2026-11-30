#!/bin/bash
# Trihelm installer (macOS).
#
#   From GitHub:      curl -fsSL https://raw.githubusercontent.com/hriday-patel19/trihelm/main/install.sh | bash
#   From a download:  bash install.sh        (run from the unzipped folder)
#
# It copies the app to ~/Trihelm and puts an "Trihelm" icon on your Desktop.
# That icon is created on your own Mac, so macOS opens it with a normal double-click.
# Missing tools are installed the first time you open Trihelm (it asks first).

set -e
REPO="${TRIHELM_REPO:-hriday-patel19/trihelm}"
BRANCH="${TRIHELM_BRANCH:-main}"
DEST="$HOME/Trihelm"
FILES=("Trihelm.command" "TRIHELM-RULES.md")

main() {
  [ "$(uname)" = "Darwin" ] || { echo "Trihelm only runs on macOS."; exit 1; }

  SRC=""
  if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
    HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    [ -f "$HERE/Trihelm.command" ] && SRC="$HERE"            # running from a downloaded folder
  fi

  mkdir -p "$DEST"
  if [ -n "$SRC" ]; then
    echo "Installing from $SRC"
    [ "$SRC" = "$DEST" ] || for f in "${FILES[@]}"; do cp "$SRC/$f" "$DEST/$f"; done
  else
    case "$REPO" in OWNER/REPO) echo "install.sh has no GitHub repository set (REPO)."; exit 1 ;; esac
    echo "Downloading from github.com/$REPO"
    TMP="$(mktemp -d)"
    for f in "${FILES[@]}"; do
      curl -fsSL "https://raw.githubusercontent.com/$REPO/$BRANCH/$f" -o "$TMP/$f"
    done
    for f in "${FILES[@]}"; do mv "$TMP/$f" "$DEST/$f"; done
    rmdir "$TMP"
  fi
  chmod +x "$DEST/Trihelm.command"

  ICON="$HOME/Desktop/Trihelm.command"
  if [ -d "$HOME/Desktop" ]; then
    printf '#!/bin/bash\nexec bash "$HOME/Trihelm/Trihelm.command" "$@"\n' > "$ICON"
    chmod +x "$ICON"
  fi

  echo
  echo "Done. Double-click \"Trihelm\" on your Desktop to start."
  echo "(Installed in $DEST. To remove: delete that folder and the Desktop icon.)"
}

main "$@"
