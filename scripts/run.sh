#!/usr/bin/env bash

# README
# *=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*
# This script runs Melon NN with uv. It picks the
# first entry point it finds, in this order:
#   1. main.py         (root of the codebase)
#   2. src/main.py
#   3. melon-nn        (the package command, melon_nn:main)
# Any extra arguments are passed on to Melon.
#
# Current File: run.sh
# Compat: Linux AND
#         MacOS AND
#         Windows Git Bash (3.2+)
# Commands: [args...] [--help|-h]
# *=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/logs.sh"

set -eo pipefail

usage() {
    info "Usage: ./scripts/run.sh [args...]"
    info "Runs main.py, then src/main.py, then the melon-nn command (first one found)."
    info "Examples:"
    info "  ./scripts/run.sh"
    info "  ./scripts/run.sh --epochs 10"
}

main() {
    if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
        usage
        exit 0
    fi

    cd "$ROOT_DIR"

    local cmd
    if [[ -f main.py ]]; then
        cmd=(uv run python main.py)
    elif [[ -f src/main.py ]]; then
        cmd=(uv run python src/main.py)
    else
        cmd=(uv run melon-nn)
    fi

    info "Running Melon: ${cmd[*]} $*"
    "${cmd[@]}" "$@"
}

main "$@"
