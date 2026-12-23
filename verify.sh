#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-only
# Checks that every original is complete and unchanged, listed, named in a NOTICE, and within the size limits.
#   bash verify.sh
# Each folder with originals has a SHA256SUMS with every file in it and a NOTICE.txt that names the licence text.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")"
MAX_FILE=95000000 MAX_ALL=600000000   # bytes; GitHub refuses files over 100 MB
bad=0; fail(){ echo "FAIL $*" >&2; bad=1; }
sums(){ if command -v sha256sum >/dev/null; then sha256sum "$@"; else shasum -a 256 "$@"; fi; }

# Files outside the folders with originals: only these.
while IFS= read -r f; do
  case "$f" in
    ./README.md|./AGENTS.md|./SECURITY.md|./verify.sh|./.gitattributes|./LICENSES/*.txt) continue ;;
    ./.github/workflows/check.yml|./.github/ISSUE_TEMPLATE/*.yml|./docs/GITHUB-SETUP.md) continue ;;
  esac
  dir="$(dirname "$f")"
  while [[ "$dir" != . && ! -f "$dir/SHA256SUMS" ]]; do dir="$(dirname "$dir")"; done
  [[ "$dir" != . ]] || fail "$f belongs to no folder with a SHA256SUMS"
done < <(find . -path ./.git -prune -o ! -type d -print)

folders=0
while IFS= read -r list; do
  dir="$(dirname "$list")"; folders=$((folders+1)); echo "== ${dir#./}"
  (cd "$dir" && sums -c SHA256SUMS) || fail "$dir: a file is missing or changed"
  listed="$(sed -n 's/^[0-9a-f]\{64\}  //p' "$list" | sort)"
  there="$(cd "$dir" && find . ! -type d ! -path ./SHA256SUMS ! -path ./NOTICE.txt | sed 's|^\./||' | sort)"
  [[ "$listed" == "$there" ]] || fail "$dir: SHA256SUMS and the files differ"
  licences="$(grep -oE 'LICENSES/[A-Za-z0-9.-]+\.txt' "$dir/NOTICE.txt" | sort -u || true)"
  [[ -n "$licences" ]] || fail "$dir: NOTICE.txt names no licence text"
  for licence in $licences; do [[ -s "$licence" ]] || fail "$dir: $licence is not here"; done
done < <(find . -path ./.git -prune -o -name SHA256SUMS -print | sort)

all=0
while IFS= read -r f; do
  size="$(wc -c < "$f")"; all=$((all+size))
  (( size <= MAX_FILE )) || fail "$f has $size bytes, more than $MAX_FILE"
done < <(find . -path ./.git -prune -o -type f -print)
(( all <= MAX_ALL )) || fail "all files together have $all bytes, more than $MAX_ALL"
(( bad == 0 )) || exit 1
echo "OK: $folders folders, $all bytes, everything listed and unchanged"
