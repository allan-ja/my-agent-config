# my-agent-config

My portable agent configuration. One clone, one command, and any coding agent works the way I work.

## Install

Paste this into any coding agent's chat:

```
Install my agent config from https://github.com/allan-ja/my-agent-config, refer to the repo's INSTALL.md for instructions.
```

Then restart the agent — skills and context files are indexed at session start.

The agent reads [`INSTALL.md`](INSTALL.md), which tells it exactly which three files to fetch and where they go for Hermes, Claude Code, Codex, and Cursor.

<details>
<summary>Or install it yourself with the script</summary>

```bash
git clone https://github.com/allan-ja/my-agent-config.git ~/my-agent-config
cd ~/my-agent-config && ./install.sh
```

```bash
./install.sh hermes       # one target only
./install.sh project      # install into the current project instead of your home config
./install.sh --link       # symlink instead of copy, so edits here apply everywhere
```

Auto-detected targets: `hermes`, `claude`, `codex`, `cursor`. A target whose config directory does not exist is skipped. An existing `AGENTS.md` / `CLAUDE.md` is backed up with a timestamp before replacement.

</details>

## What's in here

| File | Purpose |
| --- | --- |
| `AGENTS.md` | How I work. The Spec → Acknowledge → Execute loop and the hard rules. |
| `INSTALL.md` | Install procedure the pasted prompt tells the agent to follow. |
| `skills/i-have-adhd/` | Output style: action first, numbered steps, no preamble. |
| `skills/systematic-debugging/` | Root-cause debugging: understand the failure before changing code. |
| `skills/how-i-work/` | `AGENTS.md` packaged as a Hermes skill (Hermes ignores a home-level `AGENTS.md`). |
| `install.sh` | Installer. |

## The loop

1. **Spec** — goal, scope, constraints, what "done" means. No changes yet.
2. **Acknowledge** — numbered plan with time estimates. Wait for explicit go-ahead.
3. **Execute** — work the steps, restate progress every turn, verify with real output.

No file changes before approval. No commit without a plan. Full text in [`AGENTS.md`](AGENTS.md).

## Grounding

Claims get labeled inline so I can tell fact from inference:

- `[verified: <source>]` — read it, source named and openable.
- `[unverified]` — plausible, not checked.
- `[guess]` — inference from patterns or analogy.

Unverifiable means "I could not find this", never a likely-sounding invention.

## Adding a skill

Drop a folder under `skills/` containing a `SKILL.md` with YAML frontmatter (`name`, `description`), commit, and re-run `install.sh`. The folder name must match the frontmatter `name`.

## Credits

`skills/i-have-adhd/` is adapted from [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) (MIT).
