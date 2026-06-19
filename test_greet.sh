#!/usr/bin/env bash
# test_greet.sh - minimal tests for greet.sh
set -u

# shellcheck source=greet.sh
source "$(dirname "$0")/greet.sh"

fail=0
assert_eq() {
  local desc="$1" expected="$2" actual="$3"
  if [[ "$expected" == "$actual" ]]; then
    echo "  ok   - $desc"
  else
    echo "  FAIL - $desc: expected [$expected], got [$actual]"
    fail=1
  fi
}

assert_eq "default greeting" "Hello, World!" "$(greet)"
assert_eq "named greeting"   "Hello, Claude!" "$(greet Claude)"

if [[ $fail -eq 0 ]]; then
  echo "All tests passed."
else
  echo "Some tests failed."
  exit 1
fi
