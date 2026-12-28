#!/usr/bin/env bash
# Stage the same verified release files on a PR runner and on a release.
# Invoke from the repository root with a fresh directory made by mktemp -d.
set -euo pipefail
dir=${1:?expected a new staging directory}
[[ "$dir" == /* && -d "$dir" && -z "$(ls -A "$dir")" ]] || exit 1

# Same pinned Linux CLI as monthly-build.
curl -fsSL --retry 3 -o "$dir/duckdb.zip" \
  https://github.com/duckdb/duckdb/releases/download/v1.5.5/duckdb_cli-linux-amd64.zip
echo "08c0ca117111fcede14239d0093792352befdc174218c344d232c13279643d05  $dir/duckdb.zip" | sha256sum -c -
unzip -q "$dir/duckdb.zip" -d "$dir"
export PATH="$dir:$PATH"
command -v sqlite3 >/dev/null || { sudo apt-get update -q && sudo apt-get install -yq sqlite3; }
ruby scripts/package_release/check.rb . --stage "$dir/assets"
(cd "$dir/assets" && sha256sum ./* > "$dir/assets.sha256")
