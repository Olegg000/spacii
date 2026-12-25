#!/bin/sh
# spacii installer: curl -fsSL https://raw.githubusercontent.com/Olegg000/spacii/main/install.sh | sh
set -e
URL="https://raw.githubusercontent.com/Olegg000/spacii/main/spacii"
DIR="${SPACII_DIR:-$HOME/.local/bin}"

if [ "$1" = "--uninstall" ]; then
  rm -f "$DIR/spacii" && echo "spacii removed from $DIR"
  exit 0
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 is required. On macOS: xcode-select --install  (or brew install python)" >&2
  exit 1
fi

mkdir -p "$DIR"
if [ -f "./spacii" ] && head -1 ./spacii | grep -q python3; then
  cp ./spacii "$DIR/spacii"            # running from a clone of the repository
else
  curl -fsSL "$URL" -o "$DIR/spacii"
fi
chmod +x "$DIR/spacii"
echo "Installed: $DIR/spacii"

case ":$PATH:" in
  *":$DIR:"*) echo "Run: spacii" ;;
  *)
    case "${SHELL##*/}" in
      zsh) RC="$HOME/.zshrc" ;;
      bash) RC="$HOME/.bash_profile" ;;
      *) RC="" ;;
    esac
    if [ -n "$RC" ]; then
      printf '\n# spacii\nexport PATH="%s:$PATH"\n' "$DIR" >> "$RC"
      echo "Added $DIR to PATH ($RC). Open a new terminal and run: spacii"
    else
      echo "Add $DIR to your PATH and run: spacii"
    fi
    echo "To run it right now: $DIR/spacii"
    ;;
esac
