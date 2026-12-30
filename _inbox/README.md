# _inbox

Drop zone for unfiled material: pasted notes, exported data, screenshots, meeting transcripts, PDFs, and anything the user wants Claude to read but hasn't yet placed in its permanent home.

## Conventions

- **Input only.** The user drops material here for Claude to process. Claude does not write drafts or outputs here.
- **Exception — notes from sibling repos.** A session in a sibling repo may leave a note for this repo in `process-from-repo-<sibling>/`. See `.claude/rules/sibling-repo.md`.
- **Raw, not curated.** Don't tidy files here — process anything worth keeping into its permanent home in Git (`docs/`, `scripts/`, `references/`, …) and delete the original.
- **Entire folder is gitignored.** Only `README.md` and the empty subfolder scaffolding (`.gitkeep` files) are tracked. Anything you drop in locally stays local and does not need to travel between computers.
- **Exception — uploads on GitHub.** The user may upload files to `_inbox/` on GitHub themselves, for example for Claude Code on the web. Those uploads are real commits: `.gitignore` doesn't apply, they stay in history, and they reach local clones on pull. Upload only non-sensitive material.
- **Default subfolders:** `private/` (sensitive material), `images/` (screenshots, diagrams), `files/` (PDFs, exports, misc). Use them or drop directly into `_inbox/` — both work.
- **Date-prefix filenames** when the source time matters: `2026-04-06-stakeholder-notes.md`.

## For AI assistants

- Check this folder **and all its subfolders** (`private/`, `images/`, `files/`, plus any others) when the user references material you can't otherwise locate ("the notes I pasted", "the spec I dropped in", "the screenshot").
- Do not auto-read everything here every session — only when relevant to the current task.
- From the CLI, never commit or push content dropped here (no `git add -f`).
- Before filing an item in its permanent home, check it for sensitive information (names, hostnames, accounts, tokens). If you find any, tell the user before committing and decide together: anonymize or generalize it, or keep it in a gitignored private location.
- When you process an inbox item into its permanent home, suggest deleting the original to keep the inbox empty.
