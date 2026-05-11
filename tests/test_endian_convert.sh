#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT="$ROOT/scripts/endian-convert.sh"

assert_eq() {
    local expected="$1"
    local actual="$2"
    local label="$3"
    if [[ "$actual" != "$expected" ]]; then
        echo "FAIL: $label: expected '$expected', got '$actual'" >&2
        exit 1
    fi
}

assert_contains() {
    local haystack="$1"
    local needle="$2"
    local label="$3"
    if [[ "$haystack" != *"$needle"* ]]; then
        echo "FAIL: $label: expected output to contain '$needle'" >&2
        exit 1
    fi
}

result="$(
    bash -c '
        lscpu() { printf "Byte Order: Little Endian\n"; }
        file() { echo "file fallback should not be called" >&2; exit 99; }
        source "$1"
        detect_current_endian
    ' bash "$SCRIPT"
)"
assert_eq "little" "$result" "detect_current_endian parses little-endian lscpu output"

result="$(
    bash -c '
        lscpu() { printf "Byte Order: Big Endian\n"; }
        file() { echo "file fallback should not be called" >&2; exit 99; }
        source "$1"
        detect_current_endian
    ' bash "$SCRIPT"
)"
assert_eq "big" "$result" "detect_current_endian parses big-endian lscpu output"

result="$(
    bash -c '
        lscpu() { return 1; }
        grep() { command grep "$@"; }
        file() { printf "/bin/ls: ELF 64-bit MSB executable\n"; }
        source "$1"
        detect_current_endian
    ' bash "$SCRIPT"
)"
assert_eq "big" "$result" "detect_current_endian falls back to ELF MSB output"

source_output="$(bash -c 'source "$1"' bash "$SCRIPT")"
assert_eq "" "$source_output" "sourcing script does not run main"

g5_output="$(bash -c 'source "$1"; g5_le_instructions' bash "$SCRIPT")"
assert_contains "$g5_output" "PowerPC G5 Mac -> Little-Endian Conversion Guide" "g5 guide heading"
assert_contains "$g5_output" "Void Linux ppc64le" "g5 guide distro hint"

power_output="$(bash -c 'source "$1"; power_le_instructions' bash "$SCRIPT")"
assert_contains "$power_output" "IBM POWER8/9 -> Little-Endian Mode" "POWER guide heading"
assert_contains "$power_output" "ppc64le = little-endian" "POWER guide architecture hint"

echo "endian-convert helper tests passed"
