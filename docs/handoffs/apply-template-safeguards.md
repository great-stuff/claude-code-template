# Apply template safeguards to evolved repositories

Use this handoff when a repository began from this template but has since evolved independently. It adapts the safeguards in [PR #39](https://github.com/great-stuff/claude-code-template/pull/39) without treating that pull request as a patch to transplant.

## Prompt

```text
Review and selectively apply the safeguards from
https://github.com/great-stuff/claude-code-template/pull/39
to this repository.

This repository began as a template but has since evolved into an independent
project. Treat its current behavior, tooling, CI, hooks, permissions, and
documentation as the source of truth. Do not blindly copy files or replace
configuration wholesale.

Goal: adopt only the applicable safeguards from PR #39 without regressing,
loosening, or interfering with project-specific functionality.

First, audit the repository and make a short mapping for each finding:
- already present;
- applicable and missing;
- intentionally not applicable; or
- requires a project-specific alternative.

Assess these safeguards:

1. Hook reliability
   - Ensure tracked shell hooks that must execute have Git mode `100755`.
   - Do not alter executable modes for files that are not hooks or are
     intentionally non-executable.

2. Pre-tool-use protection
   - If an equivalent Claude pre-tool hook exists, keep secret-read,
     external-fetch, and destructive-command protections effective when `jq`
     is unavailable.
   - Prefer available JSON parsers such as jq, Python, Node.js, or PowerShell.
   - Fail closed when no safe parser is available.
   - Preserve any project-specific allow/block rules.

3. Secret handling
   - Do not print matched secret values, sensitive paths, commands, or staged
     content in denial messages or secret-scanner output.
   - Retain enough safe context for a developer to remediate the issue.

4. Least-privilege Claude permissions
   - Remove broad pre-approved package-install, build, or runtime commands
     unless this project demonstrably needs them.
   - Preserve permissions required by the project’s documented workflows.
   - Document any intentional stack-specific permissions.

5. Session-start behavior
   - Keep startup output informative but non-disruptive.
   - Show branch and repository context at session start.
   - Defer branch-choice prompts and task-list discussion until the user asks
     to change project state or discuss project work.

6. CI and CodeQL accuracy
   - Do not replace real build, test, lint, or deployment CI with template
     configuration checks.
   - If the repository still has template-only CI, add meaningful validation
     for the configuration it owns.
   - Keep CodeQL documentation and workflow comments accurate: do not claim
     CodeQL is active unless analysis is enabled for this project’s languages.

7. Git LFS and documentation
   - Do not route SVG files through LFS when they should remain reviewable
     text, unless this repository has a documented reason to do so.
   - Update only documentation affected by actual changes. Preserve
     project-specific setup instructions and terminology.

8. Attribution convention
   - When ChatGPT Codex authors the resulting PR, include:
     🌀 Generated with [ChatGPT Codex](https://chatgpt.com/codex)

Implementation requirements:
- Create a dedicated feature branch.
- Make the smallest compatible changes; do not re-template the repository.
- Preserve existing custom hooks, workflows, commands, and integrations.
- Add or adapt checks only where they validate real project behavior.
- Run the repository’s existing validation, lint, test, and CI-equivalent
  commands that are relevant to the changed files.
- For shell hooks, check syntax and executable Git modes.
- Run `git diff --check`.
- In the PR, explain which safeguards were applied, skipped, or adapted and why.

Do not create or merge the PR until the checks pass and the resulting diff
has been reviewed for regressions.
```
