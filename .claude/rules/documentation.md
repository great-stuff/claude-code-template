# Documentation Standards

## General Principles

- Write for the intended audience — state it explicitly at the top of every document
- Prefer short sentences and active voice
- Do not document what the code already makes obvious; document *why*, edge cases, and failure modes
- Keep docs in the repo alongside the code they describe — drift is visible in PRs
- Use Mermaid for diagrams (supported natively in GitHub Markdown)

## Audience Levels

Use one of these labels at the top of every document:

| Label | Audience |
|---|---|
| `Audience: Developer` | Engineers familiar with the codebase |
| `Audience: Ops / L2` | Operations staff who run and monitor the system |
| `Audience: L1 Support` | First-line support following a runbook |
| `Audience: Stakeholder` | Non-technical readers needing overview context |

Adjust vocabulary and assumed knowledge accordingly. Never mix audiences in one document — split into separate files if needed.

## Document Types and Templates

### Architecture Decision Record (ADR)

```markdown
# ADR-<number>: <title>

**Date:** YYYY-MM-DD
**Status:** Proposed | Accepted | Deprecated | Superseded by ADR-<n>

## Context
What situation or problem forced a decision?

## Decision
What was decided?

## Consequences
What are the trade-offs, risks, and follow-on actions?
```

Store ADRs in `docs/adr/`.

### Runbook

```markdown
# Runbook: <system or process name>

Audience: Ops / L2
Last reviewed: YYYY-MM-DD

## Overview
One paragraph: what this system does and when this runbook applies.

## Prerequisites
- Access / permissions required
- Tools needed

## Procedures

### <Procedure name>
**When to use:** ...
**Steps:**
1. ...
2. ...
**Expected outcome:** ...

## Common failure modes

### <Symptom>
**Cause:** ...
**Resolution:** ...

## Escalation
When and how to escalate beyond this runbook.
```

Store runbooks in `docs/runbooks/`.

### API Reference

- Document every public endpoint: method, path, auth, request body, response body, error codes
- Include a curl example for each endpoint
- Note rate limits, pagination, and versioning behaviour
- Generate from OpenAPI/AsyncAPI spec where possible; keep the spec as the source of truth

Store API docs in `docs/api/`.

### Data Flow / Sequence Diagram

Use Mermaid `sequenceDiagram` or `flowchart` blocks embedded directly in Markdown.
Always include a plain-English paragraph before the diagram explaining what it shows.

## Where documents go

`docs/README.md` maps each kind of document to its folder. Before writing a document or its output:

- **Pick the folder from the map**, not from where the source happens to sit. `_inbox/` holds raw
  material to process and never receives output.
- **Two audiences, one source.** The source stays in its logical folder and is the authority; the page for
  outside readers goes in `docs/deliverables/` and names its source.
- **Sensitivity, three tiers.** Secrets never reach git. Personal data and raw exports go to a gitignored
  `private/` folder, and only a de-personalised extract is tracked. Internal identifiers (hostnames, server
  names, counts, subscriptions) are generalized by default; track them only in a private repo, after the
  user decides so.
- **A folder that ships as a whole holds nothing else.** Reports, evidence and private masters about a
  package go to `docs/`, never inside the package folder, where they would be shipped with it.

### Investigation masters

During an investigation the working copy keeps the real names, so the evidence stays traceable:

1. Start the report in a `private/` subfolder of the docs folder where it would normally go, for example
   `docs/analysis/private/`, under its normal file name. `.gitignore` covers every `private/` folder under
   `docs/`, and only there.
2. Next to it, keep `<name>.placeholders.md` with the map from each real value to its placeholder.
3. Edit only the master.
4. When the investigation is complete, create the tracked copy one folder up: replace every mapped value,
   then search the copy for each real value and for identifier patterns. The search must return nothing.
   The tracked copy is output only.

The master exists on one machine only. Tell the user so when it matters, for example before they switch computers.

## Published artifacts

An artifact published to claude.ai is a durable, shareable URL. It carries no hostnames, server names,
device or user counts, subscription names or personal data, even when the source in the repo does: a link
can be forwarded beyond the audience it was made for. The session that created it is not durable, and
neither is its scratchpad.

**When the artifact is a deliverable — it has an audience, or it will be updated or shared — write
its source into `docs/deliverables/` and publish from that path.** Name it to the folder's
convention, `YYYY-MM-DD-<short-name>.html`. One-off artifacts that answer a question inside a
conversation and will never be revisited can stay in the scratchpad; the test is whether anyone
would need to change it later.

Publishing a deliverable from a scratchpad leaves its only source in a temporary folder scoped to
one session. A different session asked to update that artifact has nothing to work from and writes
a second copy in its own scratchpad — one URL, two divergent sources, neither in version control.

### Editing an artifact published earlier

1. If the repo holds the source, edit that file and republish the **same path** — the URL is kept.
2. If it does not, read the live artifact first, land the recovered content in `docs/deliverables/`,
   and edit from there.
3. Never republish from a local copy you have not checked against the live page. Someone may have
   updated it since, and publishing over them discards their work.

### Artifacts may duplicate, and should say so

`docs/deliverables/README.md` says to link to supporting material rather than duplicate it. A
self-contained artifact cannot: the reader has no access to the repo, and external references are
blocked at publish time. Artifacts therefore restate what they need and name the fuller source in
prose, so a reader inside the team can still find it.

## Style Rules

- Headings: sentence case (`## Common failure modes`, not `## Common Failure Modes`)
- Code blocks: always specify the language (`bash`, `json`, `sql`, etc.)
- Commands the reader should run: use a `bash` code block, one command per block unless they must be chained
- File paths: use backtick inline code (`` `docs/runbooks/` ``)
- Do not use bold for emphasis within a sentence more than once per paragraph
- Spell out abbreviations on first use: "Mean Time To Recovery (MTTR)"

## What to Avoid

- Do not copy-paste code into docs — link to the file and line instead
- Do not include secrets, credentials, or environment-specific values — use placeholders like `<YOUR_API_KEY>`
- Do not let docs describe a future desired state as if it were current — date-stamp aspirational content clearly
- Do not create a doc just to have one — if the code is self-explanatory, a comment suffices
