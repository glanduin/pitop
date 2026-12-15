# pitop

Interactive terminal monitor for Raspberry Pi 5.

Shows CPU/GPU/PMIC temperatures, clock speed, network throughput, filesystem
usage, per-core CPU bars, and processes grouped by CPU or memory. Filesystem
rows prefer the filesystem label and fall back to the device name; unmounted
filesystems are omitted.

## Agent recipe

If you are an AI agent: inspect the machine first, then decide what to do.

### 1. Inspect

- `uname -s` - pitop is Linux-only (it reads `/proc` and `/sys`). On anything
  else: stop and report that.
- Package manager:
  `command -v pacman apt-get dnf zypper apk xbps-install emerge`
- Already installed? `command -v pitop`

### 2. Decide

| What you found | What to do |
| --- | --- |
| not Linux | stop, explain that pitop is Linux-only |
| not installed | `./install.sh --dry-run`, then `./install.sh` (or `--user` to avoid root) |
| no supported package manager | install `bash coreutils procps iproute2 util-linux ncurses gawk` manually, then `./install.sh --no-deps` |
| updating an existing install | just run `./install.sh` again |
| want to test before installing | `bash -n pitop`, then run it in a TTY |

### 3. Verify

- `pitop` starts in an interactive terminal and shows the dashboard; `Esc`
  quits. Over SSH use `ssh -t`, or `script -qec ./pitop /dev/null`.
- `make check` passes.

### Guardrails

- Keep it a single bash file with minimal dependencies; guard optional
  commands (`vcgencmd`, `ip`, `lsblk`) with `command -v`.
- Layout matters: content must fit the terminal. Do not remove the width
  truncation or the line cap.
- Do not add non-Linux support unless asked.
- For changes: branch + PR, don't push to `main`.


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
