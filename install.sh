#!/bin/bash
# Bootstrap a new Apple Silicon Mac. Safe to run again.
set -euo pipefail

if [[ "$(uname -sm)" != "Darwin arm64" ]]; then
  echo "This setup only supports Apple Silicon Macs." >&2
  exit 1
fi

# The Homebrew installer also installs the Xcode Command Line Tools
if [[ ! -x /opt/homebrew/bin/brew ]]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

command -v chezmoi >/dev/null || brew install chezmoi

# Clones the repo to ~/.local/share/chezmoi, asks which Mac this is, applies everything
chezmoi init --apply brunogaspar
