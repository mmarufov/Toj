#!/usr/bin/env bash
# Tests share tables and reset fixtures. Use a fresh Bun process per file and stop on failure.
set -euo pipefail
cd "$(dirname "$0")/.."

export TEST_DATABASE_URL="${TEST_DATABASE_URL:-postgres://localhost:5432/toj_test}"
export DATABASE_URL="$TEST_DATABASE_URL"
find . -path './node_modules' -prune -o -name '*.test.ts' -print | LC_ALL=C sort |
  while IFS= read -r test_file; do
    bun test --timeout 15000 "$test_file"
  done
