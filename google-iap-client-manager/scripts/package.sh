#!/usr/bin/env bash
# Build dist/iap-vX.Y.Z.tar.gz and .zip from tracked files (tests excluded).
set -euo pipefail
cd "$(dirname "$0")/.."
ver=$(sed -n 's/^VERSION="\(.*\)"/\1/p' iap)
ps_ver=$(grep -oE "[0-9]+\.[0-9]+\.[0-9]+" iap.ps1 | head -1)
[[ -n $ver && $ver == "$ps_ver" ]] || { echo "版本不一致：iap=$ver iap.ps1=$ps_ver" >&2; exit 1; }
name=iap-v$ver
mkdir -p dist
for fmt in tar.gz zip; do
  git archive --format="$fmt" --prefix="$name/" -o "dist/$name.$fmt" HEAD -- . ':(exclude)tests'
done
ls -l "dist/$name".*
