# Code Style

- Use 2-space indentation (configured in .vscode/settings.json)
- Prefer simple, readable code over clever code
- Do not add comments to self-explanatory code
- Do not add type annotations, docstrings, or comments to code you did not change
- Three similar lines of code is better than a premature abstraction
- Only validate at system boundaries (user input, external APIs) — trust internal code
- In scripts (not docs): comments describe current behavior only — never narrate version history
  ("v3 changed X vs v2"); that belongs in commit messages and git log, keeps script files free of
  changelog bloat. Versioned docs (e.g. `README-vNN.md`) may legitimately describe what changed
  between versions for their readers — that's a different audience and doesn't apply here.
- Keep comments to the essential "why" — trim restatements of what the code already shows, and
  merge duplicate rationale into one note instead of repeating it near each related line
