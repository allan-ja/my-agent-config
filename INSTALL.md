# How to install

Paste this into any coding agent's chat:

```
Install my agent config from https://github.com/allan-ja/my-agent-config, refer to the repo's INSTALL.md for instructions.
```

Then restart the agent. Everything below is for the agent carrying out that request.

---

## Instructions for the agent

You are installing a user configuration: one context file plus two skills. Read this whole file first, then do the steps in order. Do not improvise a different layout.

### What you are installing

| Source file in the repo | What it is |
| --- | --- |
| `AGENTS.md` | The user's working contract: Spec → Acknowledge → Execute, hard rules, grounding rules, output style. |
| `skills/i-have-adhd/SKILL.md` | Output style: action first, numbered steps, no preamble. |
| `skills/systematic-debugging/SKILL.md` | Root-cause debugging procedure. |
| `skills/how-i-work/SKILL.md` | `AGENTS.md` packaged as a skill, for Hermes (see the Hermes note below). |

Fetch them from `https://raw.githubusercontent.com/allan-ja/my-agent-config/main/<path>`. Cloning also works but is not required.

### Where to put them

Find the config directory for the runtime you are in. Install the skills so the folder containing `SKILL.md` keeps its exact name, and the context file under the name that runtime reads.

| Runtime | Skills go in | Context file |
| --- | --- | --- |
| Hermes | `$HERMES_HOME/skills/` (default `~/.hermes/skills/`) | **Not `AGENTS.md`** — see the Hermes note below |
| Claude Code | `$CLAUDE_CONFIG_DIR/skills/` (default `~/.claude/skills/`) | `CLAUDE.md` at the config root |
| Codex | `~/.codex/skills/` | `AGENTS.md` at the config root |
| Cursor | `~/.cursor/skills/` | `AGENTS.md` in the project root |
| Anything else | wherever that runtime scans for skills | `AGENTS.md` in the project root |

If you do not know where the current runtime scans for skills, check its documentation or `--help` before guessing. If you still cannot determine it, install into the project root as `AGENTS.md` plus `.agents/skills/` and say so.

### Hermes: do not install AGENTS.md at the config root

Hermes discovers `AGENTS.md` **in the current working directory only**, and its documentation states directly: *"Don't put project rules in `~/.hermes/AGENTS.md` (or any other home-level location)."* A file placed there loads only when Hermes happens to run in that one directory — so it is silently dead for every real project.

For Hermes, install the always-on contract as a skill plus a `SOUL.md` pointer:

1. Install `skills/how-i-work/` into `$HERMES_HOME/skills/` (any category subdirectory is fine). It is `AGENTS.md` with Hermes skill frontmatter and a `## When to Use` section.
2. Append a short block to `$HERMES_HOME/SOUL.md` telling the agent to load `how-i-work` at session start, and inlining the Spec → Acknowledge → Execute rule, the claim-labeling rule, and the output shape. `SOUL.md` is always loaded when present, so these apply from message one.
3. **Back up `SOUL.md` first** (`SOUL.md.bak.<timestamp>`) and **append** — never overwrite it. It carries the agent's base identity.

`AGENTS.md` stays in the repo as the portable source of truth for every other runtime.

### Steps

1. Fetch `AGENTS.md` and every `SKILL.md` under `skills/`.
2. Back up any existing `AGENTS.md` or `CLAUDE.md` at the destination — copy it to `<name>.bak.<timestamp>` before overwriting. Never silently replace one.
3. Write the skills, one folder per skill, folder name matching the frontmatter `name`.
4. Write the context file.
5. List the exact paths you wrote, then tell the user to restart the agent — skills and context files are indexed at session start.

### Rules while installing

- Install only these three files. Do not add, reformat, or "improve" their contents.
- Do not touch unrelated config, credentials, or other skills.
- If a destination directory does not exist, that runtime is not installed — skip it and say so rather than creating it.
- Report what you actually wrote. If a step failed, say which one and why.

### Verifying

Confirm each file exists at the path you reported and that `AGENTS.md` starts with `# How I work`. Then, in a new session, check that the agent leads with an action and numbers its steps.

### Updating

Re-fetch and overwrite, keeping the backup step. To remove: delete the two skill folders and the context file.
