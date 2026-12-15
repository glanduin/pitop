# AGENTS.md

`pitop` is a single-file bash TUI that monitors a Raspberry Pi 5
(temperatures, clocks, network, filesystems, CPU/memory, processes).

- Read `README.md` before changing anything.
- Install dependencies and the tool: `./install.sh --dry-run` first, then
  `./install.sh` (or `--user` for `~/.local/bin`).
- The whole tool is the `pitop` script: keep it a single file, no build step,
  minimal dependencies.
- Always guard optional commands (`vcgencmd`, `ip`, `lsblk`) with
  `command -v` checks so it degrades gracefully on non-Pi hardware.
- Linux only (reads `/proc` and `/sys`). Do not add other OS support unless
  asked.
- Layout matters: content must fit the terminal. Width truncation and the
  line cap at terminal height are intentional - don't remove them.
- Verify with `bash -n pitop` and `make check`, then run it in a real terminal
  (`ssh -t`, or `script -qec ./pitop /dev/null`) - it requires a TTY.
