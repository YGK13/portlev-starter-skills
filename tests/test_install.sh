#!/usr/bin/env bash
# Runs install.sh twice into a throwaway HOME and checks what landed.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf -- "$TMP"' EXIT
fail() { echo "FAIL: $1" >&2; exit 1; }

HOME="$TMP" bash "$ROOT/install.sh" >/dev/null
for d in "$ROOT"/skills/*/; do
  name="$(basename "$d")"
  diff -r "$d" "$TMP/.claude/skills/$name" >/dev/null || fail "$name differs after install"
done

# A second run must back up what is there, including a user's own edit.
first="$(basename "$(ls -d "$ROOT"/skills/*/ | head -n 1)")"
echo "my edit" > "$TMP/.claude/skills/$first/mine.txt"
HOME="$TMP" bash "$ROOT/install.sh" >/dev/null
ls "$TMP"/.claude/skills-backup/"$first"-*/mine.txt >/dev/null 2>&1 || fail "user edit not backed up"
[ ! -e "$TMP/.claude/skills/$first/mine.txt" ] || fail "old file left in the new install"
[ "$(ls "$TMP/.claude/skills" | wc -l)" -eq "$(ls -d "$ROOT"/skills/*/ | wc -l)" ] || fail "extra folders in skills/"
echo "OK: install.sh installs and backs up"
