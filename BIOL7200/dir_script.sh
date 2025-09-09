#!/usr/bin/env bash
# Usage: ./dir_script.sh <path>
dir_path="$1"
mkdir -p "$dir_path"
cd "$dir_path"
pwd
