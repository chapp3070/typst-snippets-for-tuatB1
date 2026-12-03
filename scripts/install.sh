#!/bin/sh
set -e

REPO_RAW_URL="https://raw.githubusercontent.com/chapp3070/typst-snippets-for-tuatB1/main"
FILE_NAME="typst-snippets-for-tuatB1.code-snippets"
FILE_URL="$REPO_RAW_URL/$FILE_NAME"

: "${HOME:?HOME is not set}"

case "$(uname)" in
    Darwin)
        TARGET_DIR="$HOME/Library/Application Support/Code/User/snippets"
        ;;
    MINGW*|MSYS*|CYGWIN*)
        echo "Error: on Windows, run install.ps1 in PowerShell instead (see README)." >&2
        exit 1
        ;;
    *)
        TARGET_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/Code/User/snippets"
        ;;
esac

echo "Installing $FILE_NAME to $TARGET_DIR..."

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

curl -fsSL "$FILE_URL" -o "$TMP_DIR/$FILE_NAME"

if ! grep -q '"prefix"' "$TMP_DIR/$FILE_NAME"; then
    echo "Error: the downloaded file is not a snippets file: $FILE_URL" >&2
    exit 1
fi

mkdir -p "$TARGET_DIR"
cp "$TMP_DIR/$FILE_NAME" "$TARGET_DIR/$FILE_NAME"

echo "Successfully installed $FILE_NAME!"

if [ -f "$TARGET_DIR/typst.json" ]; then
    echo "Note: $TARGET_DIR/typst.json also exists. If it has the same prefixes, VS Code shows both."
fi

if [ -n "${WSL_DISTRO_NAME:-}" ]; then
    echo "Note: WSL detected. If you use VS Code on Windows, run install.ps1 in Windows PowerShell instead."
fi
