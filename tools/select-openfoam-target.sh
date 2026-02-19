#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <v9|v2412>" >&2
    exit 1
fi

target="$1"
case "$target" in
    v9|v2412) ;;
    *)
        echo "Unsupported target: $target" >&2
        echo "Supported targets: v9, v2412" >&2
        exit 1
        ;;
esac

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

for module in dynamicMesh dynamicFvMesh; do
    src="$repo_root/$module/Make/options.$target"
    dst="$repo_root/$module/Make/options"

    if [[ ! -f "$src" ]]; then
        echo "Missing template: $src" >&2
        exit 1
    fi

    cp "$src" "$dst"
    echo "Updated $dst -> options.$target"
done

echo "OpenFOAM target selected: $target"
