#!/usr/bin/env bash
set -euo pipefail

if ! command -v zsh >/dev/null; then
  echo "Skipping zsh setup: zsh is not found."
  exit 0
fi

zsh -c 'source "$1" && zsh-plugins-install' zsh "$(cd "$(dirname "$0")" && pwd)/plugins.zsh"
