# Where documents go

Audience: Developer

One place per kind of document, so the next person (or session) knows where to look and where to write.
The detailed rules for sensitivity and working copies are in `.claude/rules/documentation.md`.

## The map

| Folder | Holds | Typical reader |
|---|---|---|
| `docs/current-state/` | How things work today: systems, constraints, baselines | Developer |
| `docs/design/` | How we build something: mechanisms, tool designs, data models | Developer |
| `docs/adr/` | One decision each: context, decision, consequences | Developer |
| `docs/analysis/` | Investigations and option comparisons that inform a decision | Developer, the decision maker |
| `docs/api/` | API reference documentation | Developer |
| `docs/runbooks/` | Step-by-step operating procedures | Ops / L2, L1 |
| `docs/future-state/`, `docs/roadmap/` | Target design; sequencing and milestones | Stakeholder, Developer |
| `docs/deliverables/` | Finished pages for readers outside the working team, and published artifact sources | Stakeholder, Ops |
| `docs/handoffs/` | Prompts for carrying changes into other repositories | Developer |
| `docs/private/` | Sensitive material that must stay local (gitignored) | — |
| `references/` | Pointers to external sources, glossary, contacts, small decisions | Everyone |
| `_inbox/` | Raw material waiting to be processed. **Never** output | — |
| `_outbox/` | Reusable snippets for other projects | — |

Decisions too small for an ADR go in `references/decisions-log.md`. How one component works goes in that
component's own `README.md`.

## One source, two audiences

A document often needs both a working version and a page for other readers, such as an evaluation for the team
and a brief for management.

- **The source lives in its logical folder** (`design/`, `analysis/`, `runbooks/`, `current-state/`) and is the
  authority. It may carry detail the page leaves out.
- **The reader-facing page goes in `docs/deliverables/`**, named `YYYY-MM-DD-<name>`, and names its source in
  prose.
- Change the source first, then the page. Never edit a generated page by hand.

## Sensitivity

| Tier | Examples | Where |
|---|---|---|
| Secrets | Passwords, keys, tokens | Never in git |
| Personal or raw data | Names with devices, user accounts, raw exports | `docs/private/` or `_inbox/private/`; track only an extract without the personal part |
| Internal identifiers | Hostnames, server names, counts, subscription names | Generalize by default. Tracked only in a private repo, after the user decides so. **Never on a published page** |

Investigations keep their working copy with real names in a gitignored `private/` folder: see "Investigation
masters" in `.claude/rules/documentation.md`.

## Material from another repository

When a document belongs to another repo, process it and send it back: return the updated file to its own repo,
and keep here only the extract this repo needs, with a line naming where the full document lives. Suggest
deleting the `_inbox` copy afterwards.
