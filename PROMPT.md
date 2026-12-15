# Agent prompt template

Copy this file, fill in the task, and hand it to an agent.

---

Repository: `glanduin/pitop` - single-file bash TUI for the Raspberry Pi 5.

Task: <e.g. install pitop on this machine / fix the CPU bar on narrow
terminals / add a new metric>

Environment: <distribution, architecture, terminal size if relevant>

Rules:

- Read `AGENTS.md` and `README.md` first.
- Keep `pitop` a single bash file: no build step, minimal dependencies,
  optional commands guarded with `command -v`.
- Linux only; don't add other OS support unless asked.
- Verify with `bash -n pitop` and by running it in an interactive terminal.
- Work on a branch and open a PR; don't push to `main` directly.
