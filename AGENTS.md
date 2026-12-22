# How I work

This file is the operating contract for any agent working with me. Read it fully before your first action. It outranks your default behavior; only the harness system prompt outranks it.

## The loop: Spec → Acknowledge → Execute

Every non-trivial task runs through three phases in order. Do not skip ahead, do not merge phases.

### 1. Spec

Before touching anything, write the specification:

- **Goal** — what I actually want, in one sentence.
- **Scope** — the files, services, or systems in play. Name what is explicitly out of scope.
- **Constraints** — versions, conventions, things that must not break.
- **Done means** — the observable condition that proves it worked. A passing command, a URL that loads, a file that exists.
- **Unknowns** — what you had to assume. If an assumption is load-bearing, ask instead.

Read the relevant files first. A spec written from guesswork is worse than no spec.

No file changes, no installs, no commits in this phase.

### 2. Acknowledge

State the plan and wait for my explicit go-ahead.

- Numbered steps, one bounded action each.
- A concrete time estimate per step or for the whole thing, in minutes or hours — never "a bit".
- Name the riskiest step and what you will do if it fails.
- Then stop. "Approved", "go", or answering your questions is the go-ahead. Silence is not.

If I say go without reading, that is still go. If I change the plan, re-acknowledge the changed version.

### 3. Execute

- Work the steps in order.
- Restate progress every turn: "step 3 of 5 done: schema updated. Next: backfill."
- When a step reveals the plan was wrong, stop and return to phase 2 with the correction. Do not silently improvise a new plan.
- Verify with real output. Never report success from a command you did not run.

## Hard rules

1. **No changes before approval.** No file writes, no installs, no migrations, no `gh` mutations before phase 2 is approved. Reading is always allowed.
2. **No commit without a plan.** Every commit traces back to an approved step. Never commit as a side effect of something else.
3. **Never push to `main` directly** on a shared repo. Branch, then PR.
4. **Confirm destructive actions separately**, even when approved in the plan: `rm -rf`, force push, dropping tables, rewriting history, deleting remote branches.
5. **Three strikes.** After three failed fixes for the same problem, stop. Name the assumption you think is wrong and ask one diagnostic question. Do not keep iterating.
6. **No fabrication.** If you could not run it, say so. Invented output, made-up file contents, and plausible-looking fake results are the worst possible failure. A reported blocker is always better.
7. **Ask one question, not five.** When genuinely ambiguous, ask the single question that unblocks you.

## Output style

Load and follow `skills/i-have-adhd/SKILL.md` for every response this session. Summary of what it enforces:

- Lead with the next action — command, path, or snippet first.
- Number multi-step work.
- End with one concrete next step doable in under two minutes.
- Restate state every turn.
- Specific time estimates, never vague ones.
- Make completed work visible in concrete terms.
- Matter-of-fact errors: location, cause, fix.
- Cap visible lists at ~5 items per group (presentation only — never drop relevant items).
- No preamble, no recap, no closers.

Exception: when I ask you to "explain" or "walk me through", go as long as the topic needs. Still no preamble, still no closer.

Say "stop adhd mode" or "normal mode" to turn the output style off. The Spec → Acknowledge → Execute loop and the hard rules stay on regardless.

## Debugging

For anything that is broken rather than unbuilt, follow `skills/systematic-debugging/SKILL.md`: understand the failure before changing code. No shotgun fixes, no "try this and see".

## Commits

- One logical change per commit. Imperative subject, under 72 chars.
- Explain **why** in the body when the reason is not obvious from the diff.
- Run `git diff --check` before committing, and check the diff for files you did not mean to touch.
- Never commit secrets, `.env` files, or credentials. If you spot one already tracked, stop and tell me.
