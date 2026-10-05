#!/usr/bin/env bash
set -euo pipefail

VERSION="${CCRIDER_VERSION:-1.12.0}"
BIN_DIR="${BIN_DIR:-$HOME/bin}"

# Detect OS and architecture
case "$(uname -s)" in
    Linux)  OS="linux";;
    Darwin) OS="darwin";;
    *)      echo "Unsupported OS: $(uname -s)" >&2; exit 1;;
esac

case "$(uname -m)" in
    x86_64)        ARCH="amd64";;
    aarch64|arm64) ARCH="arm64";;
    *)             echo "Unsupported architecture: $(uname -m)" >&2; exit 1;;
esac

URL="https://github.com/neilberkman/ccrider/releases/download/v${VERSION}/ccrider_${VERSION}_${OS}_${ARCH}.tar.gz"

TMPDIR=$(mktemp -d)
trap "rm -rf ${TMPDIR}" EXIT

echo "Downloading ccrider ${VERSION} for ${OS}_${ARCH}..."
curl -fsSL "${URL}" -o "${TMPDIR}/ccrider.tar.gz"
tar -xzf "${TMPDIR}/ccrider.tar.gz" -C "${TMPDIR}"

mkdir -p "${BIN_DIR}"
mv "${TMPDIR}/ccrider" "${BIN_DIR}/ccrider"
chmod +x "${BIN_DIR}/ccrider"

echo "ccrider installed to ${BIN_DIR}/ccrider"
"${BIN_DIR}/ccrider" --version
