#!/usr/bin/env bash
# termfetch installer  —  https://github.com/shaonkabir8/termfetch
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/shaonkabir8/termfetch/main/install.sh | bash
#   … | bash -s -- --uninstall
#   … | bash -s -- --prefix /usr/local

set -euo pipefail

REPO="shaonkabir8/termfetch"
BRANCH="main"
RAW="https://raw.githubusercontent.com/$REPO/$BRANCH"
SCRIPT_NAME="termfetch"

# ── helpers ───────────────────────────────────────────────────
die()  { echo "install: error: $*" >&2; exit 1; }
info() { echo "  $*"; }
has()  { command -v "$1" >/dev/null 2>&1; }

# ── detect install prefix ─────────────────────────────────────
detect_prefix() {
  # Termux sets $PREFIX to its own sysroot
  if [ -n "${PREFIX:-}" ] && [ -d "$PREFIX/bin" ]; then
    echo "$PREFIX"
  elif [ -d /usr/local/bin ]; then
    echo /usr/local
  else
    echo /usr
  fi
}

PREFIX_DIR="${1:-}"
UNINSTALL=0

for arg in "$@"; do
  case "$arg" in
    --uninstall) UNINSTALL=1 ;;
    --prefix) shift; PREFIX_DIR="${1:-}" ;;
    --prefix=*) PREFIX_DIR="${arg#--prefix=}" ;;
  esac
done

[ -z "$PREFIX_DIR" ] && PREFIX_DIR="$(detect_prefix)"
BIN_DIR="$PREFIX_DIR/bin"
DEST="$BIN_DIR/$SCRIPT_NAME"
BASH_COMPLETIONS_DIR="$PREFIX_DIR/share/bash-completion/completions"
ZSH_COMPLETIONS_DIR="$PREFIX_DIR/share/zsh/site-functions"

# ── uninstall ─────────────────────────────────────────────────
if [ "$UNINSTALL" = 1 ]; then
  echo "Uninstalling termfetch…"
  rm -f "$DEST" \
        "$BASH_COMPLETIONS_DIR/$SCRIPT_NAME" \
        "$ZSH_COMPLETIONS_DIR/_$SCRIPT_NAME"
  echo "Done. Config and cache are kept at ~/.config/termfetch and ~/.cache/termfetch."
  exit 0
fi

# ── Termux: try pkg first ─────────────────────────────────────
# If this repo is ever accepted into the Termux community repo,
# pkg install termfetch is the preferred path.  We attempt it and
# fall through to the manual install if it isn't available yet.
if [ -n "${TERMUX_VERSION:-}" ] && has pkg; then
  echo "Termux detected — trying: pkg install termfetch"
  if pkg install -y termfetch 2>/dev/null; then
    echo "Installed via pkg. Run: termfetch"
    exit 0
  fi
  echo "  (not in pkg repo yet — falling back to direct install)"
fi

# ── download ──────────────────────────────────────────────────
echo "Installing termfetch from $RAW/$SCRIPT_NAME …"

has curl || has wget || die "curl or wget is required (pkg install curl)"

TMP="$(mktemp)" || die "mktemp failed"
trap 'rm -f "$TMP"' EXIT

if has curl; then
  curl -fsSL "$RAW/$SCRIPT_NAME" -o "$TMP"
else
  wget -qO "$TMP" "$RAW/$SCRIPT_NAME"
fi

head -1 "$TMP" | grep -q '^#!.*bash' || die "downloaded file doesn't look like a bash script"
bash -n "$TMP" 2>/dev/null || die "syntax check failed on downloaded file"

# ── install ───────────────────────────────────────────────────
mkdir -p "$BIN_DIR" || die "cannot create $BIN_DIR"
cp "$TMP" "$DEST" && chmod 755 "$DEST" || die "cannot write to $DEST"

info "Installed → $DEST"

# ── optional: shell completions ───────────────────────────────
if mkdir -p "$BASH_COMPLETIONS_DIR" 2>/dev/null; then
  "$DEST" --completion bash > "$BASH_COMPLETIONS_DIR/$SCRIPT_NAME" 2>/dev/null && \
    info "Bash completion → $BASH_COMPLETIONS_DIR/$SCRIPT_NAME" || true
fi
if mkdir -p "$ZSH_COMPLETIONS_DIR" 2>/dev/null; then
  "$DEST" --completion zsh > "$ZSH_COMPLETIONS_DIR/_$SCRIPT_NAME" 2>/dev/null && \
    info "Zsh  completion → $ZSH_COMPLETIONS_DIR/_$SCRIPT_NAME" || true
fi

# ── Termux extras hint ────────────────────────────────────────
if [ -n "${TERMUX_VERSION:-}" ]; then
  echo ""
  echo "Optional Termux extras for battery, Wi-Fi and notifications:"
  echo "  pkg install termux-api jq"
  echo "  (also install the Termux:API app from F-Droid)"
fi

echo ""
echo "All done!  Run: termfetch"
echo "Tips:  termfetch --init-config   termfetch --doctor   termfetch --help"
