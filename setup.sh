#!/usr/bin/env bash
set -e

function log() {
    local message="$1"

    echo $message >&2
}

function run_scripts() {
    local scripts_dir="$1"
    local filter="$2"

    log "Run: dir $scripts_dir"
    local scripts=$(find $scripts_dir -maxdepth 1 -mindepth 1 -executable -type f | sort)

    for script in $scripts; do
        local basename="$(basename $script)"
        if echo "$basename" | grep -qv "$filter"; then
            log "skip: $filter -- $basename"
            continue
        fi
        log "Run $script"
        .$script
    done
}

run_scripts /INSTALL $2
