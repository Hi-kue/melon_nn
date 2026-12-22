#!/usr/bin/env bash

# README
# *=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*
# This script removes build and cache artifacts from
# the whole codebase, or only from the directories you
# name (e.g. src, tests, src/melon_nn). It never enters
# version control, virtual environment or dependency
# directories (NON_ARTIFACT_SEARCH_DIRS), and it never
# touches anything outside the codebase.
#
# Current File: clean.sh
# Compat: Linux AND
#         MacOS AND
#         Windows Git Bash (3.2+)
# Commands: [dirs...] [--dry-run] [--yes|-y] [--help|-h]
# *=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*=*

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$SCRIPT_DIR/logs.sh"

set -eo pipefail

ARTIFACT_DIRS=(
    __pycache__ .mypy_cache .ruff_cache .pytest_cache
    .hypothesis htmlcov .tox .eggs venv env .env_dir
    .cache .parcel-cache .turbo .next .nuxt .svelte-kit
    storybook-static .storybook-out site
)

# Only removed from the root of the codebase, since a folder named
# build or dist deeper down could be real code.
ROOT_ARTIFACT_DIRS=(build dist)

# These are artifact directories that we don't want to scan nor
# delete anything within them since they might be useful for the
# package or library we are using.
NON_ARTIFACT_SEARCH_DIRS=(
    .git .hg .svn
    .venv .uv-cache
)

GLOB_PATTERNS=("*.egg-info" "*.dist-info")
RESOLVED_ROOT=""

usage() {
    info "Usage: ./scripts/clean.sh [dirs...] [options]"
    info "Dirs:"
    info "  (none), all, .      Clean the whole codebase (default)"
    info "  <dir>               Clean only inside <dir>, relative to the codebase root"
    info "                      or the current directory (e.g. src, tests, src/melon_nn)"
    info "Options:"
    info "  --dry-run           List directories that would be deleted without removing them"
    info "  --yes, -y           Skip confirmation prompt"
    info "  --help, -h          Show this help message"
    info "Examples:"
    info "  ./scripts/clean.sh --dry-run"
    info "  ./scripts/clean.sh src tests --yes"
    info "  ./scripts/clean.sh src/melon_nn -y"
}

resolve_scan_root() {
    local arg="${1%/}"
    RESOLVED_ROOT=""
    case "$arg" in
        all | . | "")
            RESOLVED_ROOT="$ROOT_DIR"
            ;;
        *)
            if [[ -d "$ROOT_DIR/$arg" ]]; then
                RESOLVED_ROOT="$(cd "$ROOT_DIR/$arg" && pwd)"
            elif [[ -d "$arg" ]]; then
                RESOLVED_ROOT="$(cd "$arg" && pwd)"
            else
                return 1
            fi
            ;;
    esac

    # Refuse anything outside the codebase, e.g. ".." or "/".
    if [[ "$RESOLVED_ROOT" != "$ROOT_DIR" && "$RESOLVED_ROOT" != "$ROOT_DIR/"* ]]; then
        return 1
    fi
    return 0
}

main() {
    local dry_run=false
    local skip_confirm=false
    local raw_targets=()

    while [[ $# -gt 0 ]]; do
        case "$1" in
            --help | -h)
                usage
                exit 0
                ;;
            --dry-run)
                dry_run=true
                ;;
            --yes | -y)
                skip_confirm=true
                ;;
            --all)
                raw_targets+=("all")
                ;;
            -*)
                error "Unknown option: $1"
                usage
                exit 1
                ;;
            *)
                IFS=',' read -r -a split_args <<< "$1"
                for item in "${split_args[@]}"; do
                    raw_targets+=("$item")
                done
                ;;
        esac
        shift
    done

    if (( ${#raw_targets[@]} == 0 )); then
        raw_targets=("all")
    fi

    local scan_roots=()
    for raw in "${raw_targets[@]}"; do
        if ! resolve_scan_root "$raw"; then
            error "'$raw' is not a directory inside the codebase ($ROOT_DIR)."
            exit 1
        fi
        local exists=false
        for existing in "${scan_roots[@]}"; do
            if [[ "$existing" == "$RESOLVED_ROOT" ]]; then
                exists=true
                break
            fi
        done
        if ! $exists; then
            scan_roots+=("$RESOLVED_ROOT")
        fi
    done

    local name_args=()
    local first=true
    for name in "${ARTIFACT_DIRS[@]}"; do
        $first || name_args+=(-o)
        name_args+=(-name "$name")
        first=false
    done
    for pattern in "${GLOB_PATTERNS[@]}"; do
        name_args+=(-o -name "$pattern")
    done

    local skip_args=()
    first=true
    for name in "${NON_ARTIFACT_SEARCH_DIRS[@]}"; do
        $first || skip_args+=(-o)
        skip_args+=(-name "$name")
        first=false
    done

    local targets=()
    for root in "${scan_roots[@]}"; do
        info "Scanning: $root"
        if [[ "$root" == "$ROOT_DIR" ]]; then
            for name in "${ROOT_ARTIFACT_DIRS[@]}"; do
                if [[ -d "$ROOT_DIR/$name" ]]; then
                    targets+=("$ROOT_DIR/$name")
                fi
            done
        fi
        while IFS= read -r found_dir; do
            if [[ -n "$found_dir" ]]; then
                targets+=("$found_dir")
            fi
        done < <(
            find "$root" \
                \( "${skip_args[@]}" \) -prune \
                -o \( "${name_args[@]}" \) -type d -print -prune \
                2>/dev/null
        )
    done

    if (( ${#targets[@]} == 0 )); then
        info "Nothing to clean up."
        return 0
    fi

    local word="directories"
    (( ${#targets[@]} == 1 )) && word="directory"

    info "Found ${#targets[@]} $word to remove:"
    for target_path in "${targets[@]}"; do
        info "  - $target_path"
    done

    if $dry_run; then
        info "Dry-run was set, nothing was deleted."
        return 0
    fi

    if ! $skip_confirm; then
        read -r -p "Delete all of the above? [y/N] " answer
        case "$answer" in
            [yY] | [yY][eE][sS]) ;;
            *) info "Aborted."; return 0 ;;
        esac
    fi

    local removed=0 errors=0
    for path in "${targets[@]}"; do
        if rm -rf "$path"; then
            removed=$(( removed + 1 ))
        else
            warn "Could not remove: $path"
            errors=$(( errors + 1 ))
        fi
    done

    local done_word="directories"
    (( removed == 1 )) && done_word="directory"

    if (( errors > 0 )); then
        warn "Removed $removed $done_word. $errors error(s), see output above."
    else
        success "Removed $removed $done_word."
    fi
}

main "$@"
