#!/usr/bin/env bash
set -euo pipefail

repo="$(cd "$(dirname "$0")/.." && pwd)"
src="$repo/src"

# the built site and para.site's record store
rm -rf "$src/output" "$src/.para"
