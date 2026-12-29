#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="${BIN_DIR:-$HOME/bin}"
mkdir -p "$BIN_DIR"

case "$(uname -s)" in
    Linux)
        curl -fsSL https://raw.githubusercontent.com/arduino/arduino-cli/master/install.sh |
            BINDIR="$BIN_DIR" sh
        ;;
    Darwin)
        brew install arduino-cli
        prefix=$(brew --prefix arduino-cli)
        ln -sfn "$prefix/bin/arduino-cli" "$BIN_DIR/arduino-cli"
        ;;
    *)
        echo "Unsupported OS: $(uname -s)" >&2
        exit 1
        ;;
esac

"$BIN_DIR/arduino-cli" version
