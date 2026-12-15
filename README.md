# pitop

Interactive terminal monitor for Raspberry Pi 5.

Shows CPU/GPU/PMIC temperatures, clock speed, network throughput, filesystem
usage, per-core CPU bars, and processes grouped by CPU or memory. Filesystem
rows prefer the filesystem label and fall back to the device name; unmounted
filesystems are omitted.

## Using this as an agent recipe

Hand the repository to any AI coding agent (OpenCode, Claude Code, Codex, ...)
with a one-line prompt:

> Clone `glanduin/pitop` and install it on this machine.

The agent reads `AGENTS.md` (rules) and `PROMPT.md` (task template), runs
`./install.sh`, and verifies the result - no further instructions needed.

## Usage

```sh
pitop
```

An interactive PTY is required; over SSH use `ssh -t`. Set `NO_COLOR=1` for
monochrome output. ANSI escape sequences are used automatically when terminfo
is unavailable. Press `c` / `m` to change process grouping, and `Esc` to quit.

## Install (any Linux distribution)

The installer detects your distribution's package manager, installs the
runtime dependencies from that distribution's own repositories, and installs
`pitop`:

```sh
./install.sh            # system-wide to /usr/local (uses sudo if needed)
./install.sh --user     # to ~/.local/bin, no root
./install.sh --dry-run  # show what would happen
```

Or with make:

```sh
make install         # PREFIX=/usr/local by default
make install-user    # no root
make deps            # dependencies only
```
