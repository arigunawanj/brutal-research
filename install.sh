#!/usr/bin/env sh
# Compatibility installer: Brutal Research is now maintained in brutal-skills.
set -eu
case "$#" in
  0) ;;
  1) case "$1" in --project) ;; -h|--help) echo "Usage: sh install.sh [--project] (installs latest Brutal Research from brutal-skills)"; exit 0 ;; *) echo "Unknown argument: $1" >&2; exit 2 ;; esac ;;
  *) echo "Usage: sh install.sh [--project]" >&2; exit 2 ;;
esac
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' 0
curl -fsSL 'https://github.com/arigunawanj/brutal-skills/archive/refs/heads/main.tar.gz' -o "$TMP/archive.tgz"
tar -xzf "$TMP/archive.tgz" -C "$TMP"
sh "$TMP/brutal-skills-main/install.sh" --skill brutal-research "$@"
