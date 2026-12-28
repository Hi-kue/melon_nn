#!/usr/bin/env bash

# README
# *=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*
# This script runs Melon NN with uv, through the
# melon-nn command (main in src/melon/cli.py).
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
    info "Runs the melon-nn command (main in src/melon/cli.py)."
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

    local cmd=(uv run melon-nn)

    info "Running Melon: ${cmd[*]} $*"
    "${cmd[@]}" "$@"
}

main "$@"
