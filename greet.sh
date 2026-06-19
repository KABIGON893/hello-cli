#!/usr/bin/env bash
# greet.sh - print a friendly greeting.
# Usage: ./greet.sh [name]

greet() {
  local name="${1:-World}"
  echo "Hello, ${name}!"
}

# Only run when executed directly, so tests can safely source this file.
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  greet "$@"
fi
