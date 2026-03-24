# uncle-bob × Claude Code

> Clean code principles, strict typing, TDD, and governance — adapted for Claude Code.

This is the [uncle-bob](https://github.com/robert-hoffmann/uncle-bob) repo fully
restructured for Claude Code's native skill, agent, rule, and hook system.

---

## What's Included

### Skills (9)
Auto-loaded by Claude Code based on context.

| Skill           | Activates when…                                              |
|-----------------|--------------------------------------------------------------|
| `ub-quality`    | **Always** — mandatory on every task                        |
| `ub-python`     | Working on `.py` files                                       |
| `ub-ts`         | Working on `.ts`, `.tsx`, `.js` files                        |
| `ub-react`      | Working on `.tsx` / `.jsx` files                             |
| `ub-nextjs`     | `next.config.ts` present / files in `app/`                  |
| `ub-css`        | Working on `.css` or `<style>` blocks                        |
| `ub-tailwind`   | `tailwind.config.*` present or Tailwind classes detected     |
| `ub-governance` | Architecture decisions, ADRs, CI gates                       |
| `ub-docker`     | Working on `Dockerfile`, `docker-compose*.yml`, `.dockerignore` |

### User-Invocable Skills (1)
Skills triggered manually with a slash command.

| Command       | What it does                                                       |
|---------------|--------------------------------------------------------------------|
| `/create-pr`  | Reads commits, drafts a Conventional Commits PR title and body, pushes the branch, and opens a draft PR via `gh` |

### Agents (9)
Specialized subagents you invoke by name or description.

| Agent              | Role                                                          |
|--------------------|---------------------------------------------------------------|
| `explorer`         | Read-only codebase Q&A before touching code                   |
| `code-reviewer`    | Post-implementation quality + security review                 |
| `tdd-guide`        | Enforces RED → GREEN → REFACTOR                               |
| `governance`       | ADRs, CI gates, evidence-based decisions                      |
| `teacher`          | Plain-language explanations with analogies                    |
| `python-reviewer`  | Python-specific deep review (non-Django projects)             |
| `django-reviewer`  | Django-specific deep review (models, views, DRF, migrations)  |
| `ts-reviewer`      | TypeScript-specific deep review                               |
| `react-reviewer`   | React component, hook, and Next.js page review                |

### Rules (3)
Always-on guidelines Claude follows every session.

- `quality.md` — structure, naming, documentation, error handling
- `git-workflow.md` — conventional commits, pre-commit checklist
- `testing.md` — TDD policy, coverage thresholds, test rules

### Hooks (8)
Automated guards that run on tool events.

| Hook                        | Trigger            | Action                                         |
|-----------------------------|--------------------|------------------------------------------------|
| File length guard           | After Write/Edit   | Warn if file > 300 lines                       |
| Block `npm install`         | Before Bash        | Reject — suggest `bun add`                     |
| Block `pip install`         | Before Bash        | Reject — suggest `uv add`                      |
| `console.log` detector      | After Write/Edit   | Warn on debug logs in TS/JS files              |
| Block push to `main/master` | Before Bash        | Reject direct push — use a feature branch + PR |
| Block `git push --force`    | Before Bash        | Reject force push entirely                     |
| Pre-push test reminder      | Before Bash        | Remind to run linter + type checker + tests    |
| Session recap               | On Stop            | Print changed files, branch, and health status |

---

## Install

```bash
git clone https://github.com/robert-hoffmann/uncle-bob.git
cd uncle-bob

# Global install (all projects)
./install.sh

# Project-only install + CLAUDE.md
./install.sh --project
```

### Manual install (pick what you need)

```bash
# Skills only
cp -r .claude/skills/ub-quality ~/.claude/skills/
cp -r .claude/skills/ub-python ~/.claude/skills/
cp -r .claude/skills/ub-ts ~/.claude/skills/
cp -r .claude/skills/ub-react ~/.claude/skills/
cp -r .claude/skills/ub-nextjs ~/.claude/skills/
cp -r .claude/skills/ub-docker ~/.claude/skills/

# Agents only
cp .claude/agents/code-reviewer.md ~/.claude/agents/
cp .claude/agents/tdd-guide.md ~/.claude/agents/
cp .claude/agents/django-reviewer.md ~/.claude/agents/
cp .claude/agents/react-reviewer.md ~/.claude/agents/

# Rules only
cp .claude/rules/*.md ~/.claude/rules/
```

---

## Project Setup (CLAUDE.md)

Copy the included `CLAUDE.md` to your project root and edit the stack section:

```bash
cp CLAUDE.md /your/project/CLAUDE.md
```

Claude Code reads this on every session start and knows which skills and agents to use.

---

## Directory Structure

```
uncle-bob/
├── CLAUDE.md                          # Project-level Claude Code config
├── install.sh                         # One-command installer
│
└── .claude/
    ├── skills/
    │   ├── ub-quality/
    │   │   ├── SKILL.md               # Always-on quality standards
    │   │   └── references/
    │   │       └── patterns.md        # Design pattern guide
    │   ├── ub-python/
    │   │   ├── SKILL.md
    │   │   └── references/
    │   │       └── async.md
    │   ├── ub-ts/
    │   │   ├── SKILL.md
    │   │   └── references/
    │   ├── ub-react/
    │   │   └── SKILL.md               # React functional components + hooks
    │   ├── ub-nextjs/
    │   │   └── SKILL.md               # Next.js App Router patterns
    │   ├── ub-css/
    │   │   └── SKILL.md
    │   ├── ub-tailwind/
    │   │   └── SKILL.md
    │   ├── ub-governance/
    │   │   ├── SKILL.md
    │   │   └── references/
    │   │       └── adr-template.md
    │   ├── ub-docker/
    │   │   └── SKILL.md               # Dockerfile + Compose best practices
    │   └── create-pr/
    │       └── SKILL.md               # /create-pr user-invocable skill
    │
    ├── agents/
    │   ├── explorer.md                # Read-only codebase explorer
    │   ├── code-reviewer.md           # Quality + security reviewer
    │   ├── tdd-guide.md               # TDD enforcer
    │   ├── governance.md              # ADR + CI gate writer
    │   ├── teacher.md                 # Plain-language explainer
    │   ├── python-reviewer.md         # Python specialist
    │   ├── django-reviewer.md         # Django specialist
    │   ├── ts-reviewer.md             # TypeScript specialist
    │   └── react-reviewer.md          # React + Next.js specialist
    │
    ├── rules/
    │   ├── quality.md                 # Always-on code quality rules
    │   ├── git-workflow.md            # Commit + branch conventions
    │   └── testing.md                 # TDD policy + coverage rules
    │
    └── hooks/
        └── hooks.json                 # Automated guards
```

---

## Typical Workflow

```
# 1. Understand before touching code
"Explore the codebase to understand the auth system"     → explorer agent

# 2. Write new features with TDD
"Plan the OAuth feature using TDD"                       → tdd-guide agent

# 3. During implementation — automatic
# ub-quality auto-loads on every file
# ub-react auto-loads for .tsx files
# ub-nextjs auto-loads for Next.js projects
# ub-docker auto-loads for Dockerfile / docker-compose
# hooks fire silently: block npm/pip, warn on console.log

# 4. After implementation — review
"Review the code I just wrote"                           → code-reviewer agent
"Review this React component"                            → react-reviewer agent
"Review this Django model"                               → django-reviewer agent

# 5. Architecture decisions
"Write an ADR for switching to PostgreSQL"               → governance agent

# 6. Ship
/create-pr                                               → drafts + opens PR via gh

# 7. Every session ends with
# Stop hook: prints changed files, branch, health check
# Claude outputs Session Recap: files changed + next actions
```

---

## License

MIT — same as the original [uncle-bob](https://github.com/robert-hoffmann/uncle-bob) repo.
