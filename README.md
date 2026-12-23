# Dotfiles

Personal configuration for Omarchy, installed with [mise Bootstrap](https://mise.jdx.dev/bootstrap.html).

## Fresh Omarchy installation

### 1. Install prerequisites

Install Voxtype from Omarchy's Install menu if you want to use it. Bootstrap links its
configuration. The AUR and Arch packages installed by Bootstrap are listed in
[`mise.toml`](mise.toml).

### 2. Bootstrap

Run the following from a terminal in your Hyprland session so Bootstrap can pass the
session environment to the OpenLogi agent.

```bash
mkdir -p "$HOME/Projects"

mise bootstrap \
  --from https://github.com/sgruendel/dotfiles.git \
  --from-dir "$HOME/Projects/dotfiles" \
  --force-dotfiles \
  --yes
```

Mise clones this repository into `~/Projects/dotfiles`, installs the declared packages,
and checks out TPM and Catppuccin for Tmux. Before linking the dotfiles, the `pre-dotfiles`
hook backs up existing files and uses Omarchy to install missing Node.js, Java, Go, and VS Code.
It also sets Go's module cache to `~/.cache/go`.

Use `--force-dotfiles` on a fresh Omarchy installation to replace conflicting files with
symlinks into the checkout. The backup hook runs before those files are replaced.

After linking the dotfiles, the [bootstrap task](bin/bootstrap-finalize) completes the setup.

- Sets the font to `CaskaydiaMono Nerd Font` and configures the OmaWarden SSH agent socket
  for UWSM sessions.
- Adds the ripgrep config path and sources this repository's aliases and functions from `~/.bashrc`.
- Enables and starts Syncthing as a user service and sets up the [OpenLogi agent](#openlogi-bindings).
- Installs `open-java-format` under `~/.local/bin`, installs `jactionlint` globally with mise,
  and installs OpenCode, Claude Code, Codex, Herdr, and T3 Code through Omarchy.
- Installs and enables the AI Usage Bar, Webcam Controls, Bitwarden, Spotify, AirQ, and FZF Omarchy
  plugins.
- Installs the Microsoft web apps (Outlook, Word, Excel, PowerPoint, Teams, and OneDrive) and
  HR Puls, and points their launchers at the separate Chrome profile `~/.config/google-chrome-garmin`.
- Installs the [OpenTodo](https://opentodo.instapods.app) web app, using the default browser profile.
- Removes the Basecamp, HEY, and WhatsApp web app launchers and removes the WhatsApp Slim
  extension from the Chromium and Chrome flags files.
- Runs `omarchy setup security sshd --gh-keys sgruendel` last if `sshd.service` is disabled or inactive.
  This authorizes the GitHub account's public keys for incoming SSH, disables SSH password login,
  and opens the SSH port if UFW is installed.

### 3. Verify and reload

After Bootstrap completes:

```bash
cd "$HOME/Projects/dotfiles"
mise trust
mise bootstrap status --missing

hyprctl reload
hyprctl configerrors
omarchy restart shell
```

Open a new terminal afterward so Readline and other shell-related settings are reloaded.
`mise bootstrap status --missing` checks the resources declared in `mise.toml`. Check the
bootstrap run's output for errors from the hooks and final task.

### 4. Switch the Git remote to SSH (optional)

Bootstrap clones this repository over HTTPS. To push using your GitHub SSH key,
switch the checkout's `origin` to SSH.

```bash
cd "$HOME/Projects/dotfiles"
git remote set-url origin git@github.com:sgruendel/dotfiles.git
git remote get-url origin
```

## OpenLogi bindings

The [OpenLogi bindings](openlogi/bindings.toml) target the MX Mechanical Mini with device key
`serial:2511scv1mvs8`. The Dictation, Emoji, Mic Mute, and Screen Capture keys run the corresponding
Omarchy commands.

Bootstrap creates the local config if needed and appends the bindings only when the device has
no bindings section. To change existing bindings or configure a different keyboard, edit them
in OpenLogi or in `~/.config/openlogi/config.toml` using the device key listed there.
Bootstrap also enables and restarts `openlogi-agent.service`.

## Preview before applying

Clone the repository first to preview the configured changes. If the checkout is missing,
`mise bootstrap --dry-run --from <url>` only prints the clone command.

```bash
mkdir -p "$HOME/Projects"
git clone https://github.com/sgruendel/dotfiles.git "$HOME/Projects/dotfiles"
cd "$HOME/Projects/dotfiles"

mise trust
mise bootstrap --dry-run --force-dotfiles
```

The dry run prints the hook and task commands. See `bin/bootstrap-finalize` for the steps
performed by the final task. To apply from this checkout, run `mise bootstrap --force-dotfiles --yes`.

## Backups

The `pre-dotfiles` hook copies existing files that are about to be replaced into a timestamped directory under:

```text
~/.local/state/dotfiles/bootstrap-backups/
```

The hook uses `$XDG_STATE_HOME` when set. It preserves paths relative to your home directory
and file metadata, and skips symlinks that already point into this checkout.

The final task also saves adjacent `*.before-bootstrap.*` backups before appending OpenLogi
bindings or editing Chromium or Chrome flags.

## Updating

Pull the latest dotfiles, then refresh package metadata, update the declared Tmux repositories,
and apply the configuration again.

```bash
cd "$HOME/Projects/dotfiles"
git pull --ff-only
mise bootstrap --update --yes
mise bootstrap status --missing
```

Add `--upgrade` to upgrade already installed packages and mise-managed tools as well.
Bootstrap reruns the hooks and final task. Use `--force-dotfiles` again only when intentionally
replacing a conflicting file. The backup hook saves it first.

If newly installed shell plugins do not appear, force plugin discovery with:

```bash
omarchy-shell shell rescanPlugins
```
