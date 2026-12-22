#!/usr/bin/env bash

# README
# *=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*
# This script builds Melon NN in four steps and stops
# at the first one that fails:
#   1. clean    Remove build and cache artifacts (clean.sh --yes)
#   2. format   Format the code and lint it with ruff
#   3. test     Run pytest with melon.cfg
#   4. build    Build the sdist and wheel into dist/ with uv
#
# Compatible with Linux, macOS and Git Bash on Windows.
#
# Current File: build.sh
# Compat: Linux AND
#         MacOS AND
#         Windows Git Bash (3.2+)
# Commands: [--help|-h]
# *=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/logs.sh"

set -eo pipefail

usage() {
    info "Usage: ./scripts/build.sh"
    info "Runs: clean -> format -> test -> build. Stops at the first failure."
}

main() {
    if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
        usage
        exit 0
    fi

    cd "$ROOT_DIR"

    info "(1/4) Cleaning..."
    bash "$SCRIPT_DIR/clean.sh" --yes

    info "(2/4) Formatting and linting..."
    uv run --extra dev ruff format
    uv run --extra dev ruff check

    info "(3/4) Testing..."
    uv run --extra dev pytest -c melon.cfg

    info "(4/4) Building..."
    uv build

    success "Melon NN built into dist/."
}

main "$@"
