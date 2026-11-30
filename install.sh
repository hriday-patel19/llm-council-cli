#!/bin/bash
# LLM Council CLI installer (macOS).
#
#   From GitHub:      curl -fsSL https://raw.githubusercontent.com/hriday-patel19/llm-council-cli/main/install.sh | bash
#   From a download:  bash install.sh        (run from the unzipped folder)
#
# It copies the app to ~/LLM-Council-CLI and puts an "LLM Council CLI" icon on your Desktop.
# That icon is created on your own Mac, so macOS opens it with a normal double-click.
# Missing tools are installed the first time you open LLM Council CLI (it asks first).

set -e
REPO="${LLMCOUNCIL_REPO:-hriday-patel19/llm-council-cli}"
BRANCH="${LLMCOUNCIL_BRANCH:-main}"
DEST="$HOME/LLM-Council-CLI"
FILES=("LLM-Council-CLI.command" "LLM-COUNCIL-RULES.md")

main() {
  [ "$(uname)" = "Darwin" ] || { echo "LLM Council CLI only runs on macOS."; exit 1; }

  SRC=""
  if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
    HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    [ -f "$HERE/LLM-Council-CLI.command" ] && SRC="$HERE"            # running from a downloaded folder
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
  chmod +x "$DEST/LLM-Council-CLI.command"

  ICON="$HOME/Desktop/LLM Council CLI.command"
  if [ -d "$HOME/Desktop" ]; then
    printf '#!/bin/bash\nexec bash "$HOME/LLM-Council-CLI/LLM-Council-CLI.command" "$@"\n' > "$ICON"
    chmod +x "$ICON"
  fi

  echo
  echo "Done. Double-click \"LLM Council CLI\" on your Desktop to start."
  echo "(Installed in $DEST. To remove: delete that folder and the Desktop icon.)"
}

main "$@"
