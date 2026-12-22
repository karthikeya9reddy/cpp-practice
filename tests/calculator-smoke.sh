#!/usr/bin/env bash
set -euo pipefail

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
build_dir="$(mktemp -d)"
trap 'rm -f -- "$build_dir/calculator"; rmdir -- "$build_dir"' EXIT

"${CXX:-g++}" -std=c++17 -Wall -Wextra -pedantic \
  "$root/basic projects c++/calculator.cpp" -o "$build_dir/calculator"

check_success() {
  local input="$1" expected="$2" output
  output="$(printf '%s' "$input" | "$build_dir/calculator")"
  [[ "$output" == *"$expected"* ]] || { printf '%s\n' "Expected: $expected" "Actual: $output" >&2; return 1; }
}

check_failure() {
  local input="$1" expected="$2" output
  if output="$(printf '%s' "$input" | "$build_dir/calculator" 2>&1)"; then
    printf '%s\n' "Expected a nonzero exit: $expected" >&2
    return 1
  fi
  [[ "$output" == *"$expected"* ]] || { printf '%s\n' "Expected: $expected" "Actual: $output" >&2; return 1; }
}

check_success $'2\n3\n+\n' 'the value of a+b is: 5'
check_success $'2\n3\n-\n' 'the value of a-b is: -1'
check_success $'2\n3\n*\n' 'the value of a*b is: 6'
check_success $'5\n2\n/\n' 'the value of a/b is: 2.5'
check_failure $'5\n0\n/\n' 'Division by zero is not allowed.'
check_failure $'not-a-number\n' 'Invalid first number.'
check_failure $'4\nnot-a-number\n' 'Invalid second number.'
check_failure $'4\n2\n' 'Missing operator.'
check_failure $'4\n2\n?\n' 'Invalid operator.'
printf '%s\n' 'Calculator smoke checks: 9 passed.'
