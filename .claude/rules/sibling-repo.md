# Sibling Repos

Applies only when `.claude/sibling-repos` lists a path; otherwise ignore this file. Siblings are repos that
work together with this one. The rule stops two sessions from making conflicting changes, and replaces long
hand-off prompts with direct reads.

## One owner per fact

Each shared fact has one owner: the repo that produces the evidence for it. The other repo links to the
owner's file by path, or keeps a dated summary, never a full copy. When a fact turns up in the wrong repo,
move it to its owner and leave a link behind. Record the split here once siblings exist:

| This repo owns | `<sibling>` owns |
|---|---|
| <topics and their folders> | <topics and their folders> |

## One writer per repo

- **A session writes only in its home repo**: the repo it was started in.
- **It may read a sibling freely.** The session-start hook prints the `/add-dir` line that gives access.
- **Sessions can run in parallel**, one per repo. Never two sessions in the same repo.
- **A direct edit in a sibling** needs all three: the user asks for it explicitly, the sibling's
  `git status` is clean (otherwise another session may be working there), and a feature branch there.

## Notes between repos

Anything the other repo has to act on goes there as a short note. This is the one exception to writing only
in the home repo.

- **Where:** `<sibling>/_inbox/process-from-repo-<this repo, lowercase>/`. Notes for this repo arrive in
  `_inbox/process-from-repo-<sibling, lowercase>/`. Check that `_inbox/` is gitignored in the sibling first.
- **Name:** `YYYY-MM-DD-<topic>.md`.
- **Content:** what changed, the paths of the authority files (not their content), and what the other repo
  should do. A few lines, not a full prompt.
- **The sender only adds notes.** It never edits or deletes anything there. The receiver deletes a note once
  it is processed.
- **Hostnames are allowed in a note**, because it stays local. They still never go into published pages.

## Relation to other rules

- `session-start.md`: the hook's sibling block is mentioned in the first reply, like the branch.
- `documentation.md`: the sensitivity tiers still apply to anything that lands in a sibling.
- `mental-models.md`: a sibling's uncommitted changes are a trust/handoff signal. Ask before writing there.
