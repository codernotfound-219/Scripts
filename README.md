# macOS Scripts

A small collection of personal scripts I run on my Mac.

## Contents

- `batteryHelper.applescript` — background battery notifier (low battery + “charged enough” alerts)
- `tmux-session-picker.sh` — `fzf`-powered tmux session switcher with rename/delete actions

## Prerequisites

### General

- macOS (these scripts are tailored for it)

### For `tmux-session-picker.sh`

- `tmux`
- `fzf`

On macOS with Homebrew:

```sh
brew install tmux fzf
```

## Scripts

### `batteryHelper.applescript`

Shows macOS alert dialogs based on battery state:

- **Charged alert** when charging and battery is above ~79%
- **Low alert** when discharging and battery is below ~21%

Implementation notes:

- Reads battery percentage and status via `pmset -g batt`.
- Uses the AppleScript `idle` handler to run periodically (designed to run as a “stay-open” applet).

#### Run it

This script is intended to be run as a **stay-open** AppleScript application (so the `idle` handler keeps firing):

1. Open `batteryHelper.applescript` in **Script Editor**.
2. Use **File → Export…**.
3. Choose **File Format: Application**.
4. Enable **Stay open after run handler**.
5. (Optional) Add it to **Login Items** so it starts on login.

Tuning:

- Thresholds are hard-coded (79% and 21%) inside the `idle` handler.
- Check interval:
  - Normal “do nothing” sleep is ~13 minutes.
  - After showing an alert, it checks again after 2 minutes.

### `tmux-session-picker.sh`

An interactive tmux session picker using `fzf`.

Features:

- Shows all sessions and marks the current one
- **Enter** switches to the highlighted session
- **Ctrl+d** prompts to delete the highlighted session (refuses to kill the last session)
- **Ctrl+r** renames the highlighted session

#### Install / run

Make it executable:

```sh
chmod +x ./tmux-session-picker.sh
```

Run it from *inside* a tmux client:

```sh
./tmux-session-picker.sh
```

#### Suggested tmux key binding

Add something like this to `~/.tmux.conf`:

```tmux
bind-key s run-shell "/absolute/path/to/scripts/tmux-session-picker.sh"
```

Reload tmux config:

```sh
tmux source-file ~/.tmux.conf
```

#### CLI modes

The script also exposes internal subcommands:

```sh
./tmux-session-picker.sh --list
./tmux-session-picker.sh --kill <session-name>
./tmux-session-picker.sh --rename <session-name>
```

## Adding more scripts

A few conventions that help keep this folder tidy:

- Prefer `#!/usr/bin/env bash` + `set -euo pipefail` for shell scripts.
- Name scripts by purpose (verb-noun works well).
- Keep scripts non-interactive by default; add flags for interactive modes.
- Document new scripts in this README with prerequisites + a minimal usage example.
