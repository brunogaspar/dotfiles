# Mac setup

Apps come from Homebrew, configs from [chezmoi](https://www.chezmoi.io), secrets and SSH
keys from 1Password. Development runs in Docker, so a Mac needs very little installed.

| | Studio | MacBook |
|---|---|---|
| Apps, shell, git, SSH, macOS preferences | yes | yes |
| OrbStack, direnv, jq (all docker-dev needs) | yes | yes |
| Local PHP, Composer, Node, pnpm, Python | no | yes, PHP from Homebrew, the rest from [mise](https://mise.jdx.dev) |
| ffmpeg, ImageMagick, Stripe CLI and similar | no | yes |

This repo is public: no tokens, internal hostnames or client names in it.

## New Mac

1. Update macOS, sign in to your Apple ID and the App Store.
2. Run the bootstrap (it asks for your password, which Mac this is, and your git email):

   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/brunogaspar/dotfiles/main/install.sh)"
   ```

   If something fails halfway, run `chezmoi apply` to continue.
3. Do the manual steps below.

### Manual steps

- **1Password**: sign in, then turn on Settings > Developer > SSH agent and CLI integration.
- **App Store apps**: `brew bundle --file "$(chezmoi source-path)/../Brewfile.mas"`
- **Sign in**: `gh auth login`, Adobe, Dropbox, Google Drive, Slack, JetBrains, VS Code Settings Sync.
- **OrbStack**: open it once, which sets up the `docker` command.
- **docker-dev**: clone it into an empty folder and run `make init`. It installs dnsmasq, clones the
  projects, trusts the local certificate, and asks for the Composer credentials. Inside each
  project, direnv points `php`, `composer` and `pnpm` at the containers.
- **Private files**, copied from the old Mac or 1Password:
  - `~/.zshrc.local`: project aliases
  - `~/.ssh/config.d/`: private SSH hosts
  - `~/.config/mise/config.local.toml`: private CLI tools (MacBook)
  - `~/.npmrc`: registries (prefer creating new tokens)
- **No Homebrew package found**: Cricut Design Space, Autenticação.gov, Paraframe.
- **Not checked, install from the vendor**: Vendus, Moloni connector, Epson scanner software.

## Before wiping a Mac

Docker volumes are not in git or Dropbox. Export any database worth keeping first.

## Existing Mac

`~/.zshrc`, `~/.zprofile` and `~/.gitconfig` get replaced. Move private aliases to
`~/.zshrc.local`, then run `chezmoi init brunogaspar` and read `chezmoi diff` before
`chezmoi apply`. An existing `~/.ssh/config` is left alone.

## Day to day

| To | Do |
|---|---|
| Add an app or CLI | `chezmoi cd`, edit `Brewfile.apps` or `Brewfile`, `chezmoi apply` |
| Change a config | `chezmoi edit --apply ~/.zshrc` |
| Change a runtime (MacBook) | `chezmoi edit --apply ~/.config/mise/config.toml` |
| Get changes from the other Mac | `chezmoi update` |
| Install something on one Mac only | `Brewfile.macbook` or `Brewfile.studio` |
