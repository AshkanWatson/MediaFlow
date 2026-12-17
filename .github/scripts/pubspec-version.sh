#!/usr/bin/env bash
# Prints the app version from pubspec.yaml without the +build suffix (e.g. "1.3.1"),
# and fails if it is not semantic versioning (X.Y.Z or X.Y.Z-prerelease).
set -euo pipefail

PUBSPEC="${1:-pubspec.yaml}"
RAW=$(sed -n 's/^version:[[:space:]]*//p' "$PUBSPEC" | tr -d "\"' \r")
VERSION=${RAW%%+*}
SEMVER='^(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)(-[0-9A-Za-z.-]+)?$'

if ! [[ "$VERSION" =~ $SEMVER ]]; then
  echo "::error file=$PUBSPEC::version '$RAW' is not semantic (expected X.Y.Z or X.Y.Z-pre)" >&2
  exit 1
fi

echo "$VERSION"
