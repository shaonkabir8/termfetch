#!/usr/bin/env bash
# termfetch smoke tests — run as: bash tests/smoke.sh ./termfetch
set -euo pipefail

TF="${1:-termfetch}"
PASS=0; FAIL=0

ok()   { echo "  PASS  $1"; PASS=$((PASS+1)); }
fail() { echo "  FAIL  $1: $2"; FAIL=$((FAIL+1)); }

check() {
  local desc="$1"; shift
  if "$TF" "$@" >/dev/null 2>&1; then ok "$desc"; else fail "$desc" "exit $?"; fi
}

check_output() {
  local desc="$1" pattern="$2"; shift 2
  local out
  out="$("$TF" "$@" 2>/dev/null)" || { fail "$desc" "non-zero exit"; return; }
  if grep -q "$pattern" <<<"$out"; then ok "$desc"; else fail "$desc" "pattern '$pattern' not found"; fi
}

echo "termfetch smoke tests  (script: $TF)"
echo "──────────────────────────────────────"

check        "--help"           --help
check        "--version"        --version
check_output "--version text"   "1\." --version
check        "--list-logos"     --list-logos
check        "--list-modules"   --list-modules
check        "--plain"          --plain
check        "--no-logo"        --no-logo
check        "--json"           --json
check_output "--json has keys"  '"os"' --json
check        "--env"            --env
check_output "--env TF_OS"      'TF_OS=' --env
check        "--oneline"        --oneline
if "$TF" --time --plain --no-logo 2>&1 | grep -q 'ms'; then ok "--time output"; else fail "--time output" "no ms"; fi
check        "--no-cache"       --no-cache --plain
check        "--no-parallel"    --no-parallel --plain
check        "--no-plugins"     --no-plugins --plain
check        "--bar-style dots" --bar-style dots --plain
check        "--bar-style ascii" --bar-style ascii --plain
check        "--layout stack"   --layout stack --plain
check        "--layout side"    --layout side --plain
check        "preset dracula"   --preset dracula --plain
check        "preset nord"      --preset nord --plain
check        "gradient custom"  --gradient '#ff0000:#0000ff' --plain
check        "gradient dir h"   --gradient '#ff0000:#0000ff' --gradient-dir h --plain
check        "gradient dir d"   --gradient '#ff0000:#0000ff' --gradient-dir d --plain
check        "logo android"     -l android --plain
check        "logo tux"         -l tux --plain
check        "-m os,kernel"     -m os,kernel --plain
check        "--add date"       --add date --plain
check        "--hide ip"        --hide ip --plain
check        "--check"          --check; true   # may exit 1 on low battery etc — still must not crash
check        "--doctor"         --doctor

echo "──────────────────────────────────────"
echo "Results: $PASS passed, $FAIL failed"
[ "$FAIL" -eq 0 ]
