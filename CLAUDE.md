# uncle-bob — Claude Code Configuration

> Clean code principles, strict typing, TDD, and governance for every session.

## Version & Tooling Policy

Never hardcode version numbers. Always detect from `package.json`, lockfiles, and `pyproject.toml`.
Use web search to verify latest stable patterns when uncertain.

| Technology  | Version Policy  | Primary Tool | Fallback    |
|-------------|-----------------|--------------|-------------|
| Node.js     | Latest LTS      | bun          | npm / node  |
| Python      | Latest stable   | uv           | pip         |
| TypeScript  | Latest stable   | via bun/npm  | —           |
| React       | Latest stable   | via bun/npm  | —           |
| Next.js     | Latest stable   | via bun/npm  | —           |
| Tailwind    | Latest stable   | —            | —           |
| Pydantic    | v2+             | —            | —           |
| Django      | Latest stable   | uv           | pip         |
| Docker      | Latest stable   | docker       | —           |

---

## Mandatory Skills

Always apply `ub-quality` on every task — no exceptions.

Apply `ub-docker` on every task touching `Dockerfile`, `docker-compose*.yml`, or `.dockerignore`.
Apply `ub-react` on every task touching `.tsx` / `.jsx` files.
Apply `ub-nextjs` on every task in a Next.js project (`next.config.ts` present, or files in `app/`).

---

## Agents

Use these subagents for focused, delegated work:

| Agent              | When to use                                                                      |
|--------------------|----------------------------------------------------------------------------------|
| `explorer`         | Read-only codebase Q&A before making changes                                     |
| `code-reviewer`    | After any implementation — quality, security, maintainability                    |
| `tdd-guide`        | When writing new features — enforce RED→GREEN→REFACTOR                           |
| `governance`       | Architecture decisions, ADRs, repo gates, TDD policy                             |
| `teacher`          | Explain code in plain language, beginner-friendly walkthroughs                   |
| `python-reviewer`  | After touching `.py` files in non-Django projects                                |
| `django-reviewer`  | After touching `.py` files in a Django project (models, views, serializers, etc.)|
| `ts-reviewer`      | After touching `.ts` / `.tsx` / `.js` files                                      |
| `react-reviewer`   | After touching `.tsx` / `.jsx` files or Next.js pages, layouts, and actions      |

---

## Rules (always follow)

- Follow `ub-quality` standards on every file touched
- TDD: write failing test first, then implementation, then refactor
- Never commit secrets, hardcoded credentials, or API keys
- Keep files under 300 lines — split if larger
- Use `uv` for Python, `bun` for Node.js by default
- Run linter + type checker before considering a task done
- Document public APIs and exported functions

---

## Hooks

- `pre-commit`: run linter and type checker
- `post-edit`: warn if file exceeds 300 lines
- `pre-bash`: block direct `npm install` (use `bun add` or `uv add`)
- `pre-push`: block direct push to `main`/`master` and force pushes
- `stop`: after every session, print a recap of changes and project state

---

## Session Recap (mandatory final step)

After every task that modifies files, Claude must output:

### What was done
- Bullet list of every file created or modified, with one line explaining the change

### Project state
- Current branch and last commit
- Any uncommitted changes remaining
- Files approaching the 300-line limit (if any)
- TODOs or follow-up actions identified during the session
