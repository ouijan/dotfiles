# dotfiles

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/).

## New machine setup

1. Install chezmoi and apply (prompts for git email + Bitwarden Secrets machine token):

   ```bash
   sh -c "$(curl -fsLS get.chezmoi.io)" -- -b ~/.local/bin init --apply git@github.com:ouijan/dotfiles.git
   ```

   The secrets template needs the `bws` CLI at apply time. If the first apply fails
   on it, install packages (step 2) and re-run `chezmoi apply`.

2. Install packages and shell (Oh My Zsh, p10k, plugins):

   ```bash
   ~/.local/bin/ouijan-install
   ```

   Supports macOS (brew), Arch and derivatives like CachyOS (pacman), and
   Debian/Ubuntu (apt). Safe to re-run; it also installs mise and the global
   node/pnpm/bun from `~/.config/mise/config.toml` (Linux only), and the Google
   Cloud CLI into `~/.google-cloud-sdk` (then run `gcloud auth login`).

   Then authenticate GitHub and register the SSH key for commit signing
   (`.gitconfig` signs with `~/.ssh/id_ed25519.pub` when it exists):

   ```bash
   gh auth login
   gh auth refresh -s admin:ssh_signing_key
   gh ssh-key add ~/.ssh/id_ed25519.pub --type signing --title "$(hostname)"
   chezmoi apply   # picks up gh as the HTTPS credential helper
   ```

3. Switch shell and finish:

   ```bash
   chsh -s "$(command -v zsh)"
   ```

   Neovim plugins bootstrap on first launch.

## Updating

- Any machine: `chezmoi update` (pull + apply)
- Primary (macOS) only: `chezmoi add`/`re-add` auto-commits and pushes to main
  (configured in `.chezmoi.toml.tmpl`). Remote machines are consumers.

## Layout

```
dot_config/           ~/.config/  (nvim, tmux, herdr, opencode, lazygit, ...)
dot_pi/private_agent/ pi coding agent (settings, extensions, themes)
dot_zshrc             zsh + Oh My Zsh + p10k
private_dot_local/bin CLI scripts (~/.local/bin)
.chezmoitemplates/    per-OS package install scripts
.chezmoiignore        OS-conditional exclusions (macOS-only tools skipped on Linux)
.chezmoi.toml.tmpl    machine config: prompts for email + bws token
```

## Secrets

`~/.secrets.zsh` is generated at apply time from Bitwarden Secrets Manager via the
`bws` CLI and the machine access token stored in `~/.config/chezmoi/chezmoi.toml`.
No secrets are committed to this repo.
