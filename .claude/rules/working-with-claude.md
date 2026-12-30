# Working with Claude — collaboration defaults

How to collaborate on this repo, distilled from frontier Claude prompting guidance. This rule covers
only what the other rules don't — it complements, never repeats, `goal-driven-execution.md` (goals +
verify), `mental-models.md` (calibration), and `code-style.md` (simplicity).

## Ask, don't guess

- On a genuine fork — ambiguous requirement, two reasonable approaches, missing decision — default to
  **AskUserQuestion** rather than picking silently. Clicking options is cheaper and more accurate than
  a wall of prose, for both sides.
- Reserve it for real decisions (mutually-exclusive choices). For obvious defaults, proceed and say
  what you assumed. For open-ended thinking, use prose. Lean on it for high-blast-radius forks; don't
  ceremonially ask about trivia.

## Name the output

- State format, length, tone, and order — "5 bullets, each under 15 words, start with a verb" beats
  "summarize this". The model sizes the answer to the instruction.
- **Positive instructions over negative.** "Write plain English a 16-year-old could read aloud" sticks;
  "don't use jargon" doesn't.

## Don't trust the first answer (high-stakes work)

- Before committing to an interpretation or shipping something with real blast radius, pressure-test it:
  have the work argued against from a second angle — a second model, a fresh-context subagent, or a
  stronger reviewer. A passing self-test is not proof. This operationalizes `mental-models.md`'s
  "confidence exceeds evidence" check.
- **Evidence over assertion.** Audit claims against actual tool output before reporting. If something
  is unverified, say so. If a test or command failed, show the output — don't summarize it away.

## Keep the always-loaded layer lean

- `CLAUDE.md` and the rule files load every session; a bloated always-on layer makes the model ignore
  parts of it. Put sometimes-used procedures in **Skills** (`.claude/skills/`, load on demand), not in
  `CLAUDE.md`. Prefer editing an existing rule over adding a new one.

## Scope and context discipline

- Give Claude Code a tight scope before it explores — name the files and the goal so it doesn't read
  the whole repo. Batch related edits/asks into one turn (fewer context reloads).
- Use **plan mode** before multi-file edits, refactors, or anything with non-obvious blast radius —
  inspect and plan before touching code.
- When a session grows long or the topic shifts, carry context forward deliberately (memory,
  `TASKS.md`, a short session-notes summary) rather than letting one thread sprawl.

## Relation to other rules

- `goal-driven-execution.md` — the verify step that tells you the approach actually worked.
- `mental-models.md` — the calibration this rule's "ask" and "don't trust first answer" defaults serve.
