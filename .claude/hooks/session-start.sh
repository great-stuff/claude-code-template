#!/bin/bash
# SessionStart hook — runs at the start of every Claude Code session.
#
# PURPOSE:
#   1. Surface git state (branch, status) so Claude can confirm the workspace.
#   2. Surface the main-branch rule before an edit is requested.
#   3. In remote (web) sessions only, install project dependencies.
#
# HOW TO EXTEND:
#   Uncomment the relevant dep-install block in the REMOTE-ONLY section below.

set -euo pipefail

# -------------------------------------------------------
# Always-run: git state and branch notice
# -------------------------------------------------------
echo "=== Session Start ==="
echo "Project dir : ${CLAUDE_PROJECT_DIR:-$(pwd)}"
echo "Date/time   : $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
echo ""

echo "--- Git status ---"
git status --short --branch 2>/dev/null || { echo "(not a git repo — skipping)"; exit 0; }
echo ""

CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "")

if [ -f "TASKS.md" ]; then
  OPEN_TASKS=$(grep -E '^\s*-\s*\[ \]' TASKS.md || true)
  if [ -n "$OPEN_TASKS" ]; then
    # The "Open tasks" heading below is the source of truth — .claude/rules/session-start.md
    # tells Claude to look for this section. Do not rename without updating the rule.
    echo "--- Open tasks (TASKS.md) ---"
    echo "$OPEN_TASKS"
    echo ""
    echo "Claude: mention these only when the user asks about project work or planning."
    echo ""
  fi
fi

# Sibling repos (.claude/rules/sibling-repo.md): branch, uncommitted changes, notes waiting here.
# Prints nothing when .claude/sibling-repos is missing or holds only comments.
SIBLINGS=$(grep -vE '^[[:space:]]*(#|$)' .claude/sibling-repos 2>/dev/null | tr -d '\r' || true)
if [ -n "$SIBLINGS" ]; then
  echo "--- Sibling repos ---"
  while IFS= read -r rel; do
    if ! git -C "$rel" rev-parse --git-dir >/dev/null 2>&1; then
      echo "$rel: not found on this machine"
      continue
    fi
    path=$(cd "$rel" && pwd)
    name=$(basename "$path")
    winpath=$(cygpath -w "$path" 2>/dev/null || echo "$path")
    branch=$(git -C "$rel" branch --show-current)
    dirty=$(git -C "$rel" status --porcelain 2>/dev/null | wc -l | tr -d ' ')
    warning=""
    if [ "$dirty" != "0" ]; then
      warning=" (another session may be working there: do not write in it)"
    fi
    inbox="_inbox/process-from-repo-$(echo "$name" | tr '[:upper:]' '[:lower:]')"
    notes=0
    if [ -d "$inbox" ]; then
      notes=$(find "$inbox" -maxdepth 1 -type f -name '*.md' | wc -l | tr -d ' ')
    fi
    echo "$name: branch ${branch:-(detached)}, $dirty uncommitted file(s)$warning"
    echo "  read access: /add-dir $winpath"
    echo "  notes from it waiting here: $notes ($inbox/)"
  done <<< "$SIBLINGS"
  echo ""
  echo "Claude: in the first reply, give the /add-dir line and mention waiting notes. Write only in this repo; for a sibling, leave a note in its _inbox/process-from-repo-<this repo>/."
  echo ""
fi

if [ "$CURRENT_BRANCH" = "main" ] || [ "$CURRENT_BRANCH" = "master" ]; then
  echo "--- Branch notice ---"
  echo "Current branch: $CURRENT_BRANCH"
  echo "Claude: before a user-requested edit, commit, or PR action, propose a feature branch."
  echo ""
fi
# -------------------------------------------------------
# Remote-only: project dependency installation
# -------------------------------------------------------
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  echo "=== Session ready (local) ==="
  exit 0
fi

git fetch --quiet origin 2>/dev/null || echo "(fetch skipped — no network or credentials)"

# -------------------------------------------------------
# ADD PROJECT-SPECIFIC SETUP BELOW
# -------------------------------------------------------
# Uncomment the block that matches your project's stack.
# You can have multiple blocks if the project uses several ecosystems.

# --- Node.js / npm ---
# if [ -f "package.json" ]; then
#   echo "--- Installing npm dependencies ---"
#   npm install
#   echo "npm install complete"
# fi

# --- Node.js / pnpm ---
# if [ -f "pnpm-lock.yaml" ]; then
#   echo "--- Installing pnpm dependencies ---"
#   corepack enable pnpm
#   pnpm install
#   echo "pnpm install complete"
# fi

# --- Python / pip ---
# if [ -f "requirements.txt" ]; then
#   echo "--- Installing Python dependencies ---"
#   pip install -r requirements.txt --quiet
#   echo "pip install complete"
# fi

# --- Python / Poetry ---
# if [ -f "pyproject.toml" ]; then
#   echo "--- Installing Poetry dependencies ---"
#   pip install poetry --quiet
#   poetry install --no-interaction
#   echo "poetry install complete"
# fi

# --- Environment variables ---
# Persist any required env vars for the session using $CLAUDE_ENV_FILE:
# echo 'export MY_VAR="value"' >> "$CLAUDE_ENV_FILE"

echo "=== Session ready ==="
