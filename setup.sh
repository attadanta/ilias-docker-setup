#!/usr/bin/env bash
set -e

function run_scripts() {
    local scripts_dir="$1"
    ls $scripts_dir

    echo "Run: dir $scripts_dir"
    scripts=$(find $scripts_dir -maxdepth 1 -mindepth 1 -executable -type f | sort)

    for script in $scripts; do
        echo "Run $script"
        .$script
    done
}

run_scripts /INSTALL
