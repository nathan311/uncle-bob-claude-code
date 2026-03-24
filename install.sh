#!/usr/bin/env bash
# uncle-bob → Claude Code installer
# Usage:
#   ./install.sh              # global install (~/.claude)
#   ./install.sh --project    # project install (./.claude)

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="$HOME/.claude"
MODE="global"

# Parse args
for arg in "$@"; do
  case $arg in
    --project) TARGET="$(pwd)/.claude"; MODE="project" ;;
    --help)
      echo "Usage: ./install.sh [--project]"
      echo "  --project   Install into current project's .claude/ (not global)"
      exit 0 ;;
  esac
done

echo "🎯 Installing uncle-bob skills & agents → $TARGET ($MODE)"
echo ""

# Create directories
mkdir -p "$TARGET/skills"
mkdir -p "$TARGET/agents"
mkdir -p "$TARGET/rules"
mkdir -p "$TARGET/hooks"

# ── Skills ──────────────────────────────────────────────────────────────────

SKILLS=(ub-quality ub-python ub-ts ub-vuejs ub-nuxt ub-css ub-tailwind ub-governance)

for skill in "${SKILLS[@]}"; do
  SRC="$REPO_DIR/.claude/skills/$skill"
  DEST="$TARGET/skills/$skill"
  if [ -d "$SRC" ]; then
    cp -r "$SRC" "$DEST"
    echo "  ✅ skill: $skill"
  else
    echo "  ⚠️  skill not found: $skill (skipping)"
  fi
done

# ── Agents ───────────────────────────────────────────────────────────────────

AGENTS=(explorer code-reviewer tdd-guide governance teacher python-reviewer ts-reviewer vue-reviewer)

for agent in "${AGENTS[@]}"; do
  SRC="$REPO_DIR/.claude/agents/$agent.md"
  if [ -f "$SRC" ]; then
    cp "$SRC" "$TARGET/agents/$agent.md"
    echo "  ✅ agent: $agent"
  else
    echo "  ⚠️  agent not found: $agent (skipping)"
  fi
done

# ── Rules ─────────────────────────────────────────────────────────────────────

for rule in "$REPO_DIR/.claude/rules/"*.md; do
  if [ -f "$rule" ]; then
    name="$(basename "$rule")"
    cp "$rule" "$TARGET/rules/$name"
    echo "  ✅ rule: $name"
  fi
done

# ── Hooks ─────────────────────────────────────────────────────────────────────

HOOKS_SRC="$REPO_DIR/.claude/hooks/hooks.json"
HOOKS_DEST="$TARGET/hooks/hooks.json"

if [ -f "$HOOKS_SRC" ]; then
  if [ -f "$HOOKS_DEST" ]; then
    echo ""
    echo "  ⚠️  hooks.json already exists at $HOOKS_DEST"
    echo "     Merging manually recommended. Skipping auto-overwrite."
    echo "     Compare: $HOOKS_SRC"
  else
    cp "$HOOKS_SRC" "$HOOKS_DEST"
    echo "  ✅ hooks: hooks.json"
  fi
fi

# ── CLAUDE.md ─────────────────────────────────────────────────────────────────

if [ "$MODE" = "project" ]; then
  CLAUDE_DEST="$(pwd)/CLAUDE.md"
  if [ ! -f "$CLAUDE_DEST" ]; then
    cp "$REPO_DIR/CLAUDE.md" "$CLAUDE_DEST"
    echo "  ✅ CLAUDE.md → project root"
  else
    echo "  ⚠️  CLAUDE.md already exists — skipping (merge manually)"
  fi
fi

echo ""
echo "✨ Done! uncle-bob is installed ($MODE)."
echo ""
if [ "$MODE" = "global" ]; then
  echo "  Skills, agents, rules, and hooks are available in all your projects."
  echo "  Copy CLAUDE.md to a project root to activate per-project config:"
  echo "    cp $REPO_DIR/CLAUDE.md /your/project/CLAUDE.md"
else
  echo "  Skills, agents, rules, and hooks are installed for this project only."
fi
echo ""
echo "  Verify with: claude --version && ls $TARGET/skills"
