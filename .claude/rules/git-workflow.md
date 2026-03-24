# Git Workflow Rules

## Commit Messages (Conventional Commits)

Format: `type(scope): description`

| Type     | When to use                              |
|----------|------------------------------------------|
| feat     | New feature                              |
| fix      | Bug fix                                  |
| refactor | Code change that neither fixes nor adds  |
| test     | Adding or updating tests                 |
| docs     | Documentation only                       |
| chore    | Build, tooling, or dependency updates    |

Examples:
```
feat(auth): add JWT refresh token support
fix(user): handle null email in profile update
test(cart): add edge cases for empty cart
```

## Branch Naming

`type/short-description` — e.g. `feat/user-auth`, `fix/null-email`

## Before Every Commit

Run in order:
1. Linter (`ruff check` / `biome check` / `eslint`)
2. Type checker (`mypy` / `tsc --noEmit`)
3. Tests (`pytest` / `vitest run`)

Never commit if any of these fail.

## Never Commit

- Secrets, API keys, or credentials
- `console.log` or `print` debug statements
- Commented-out code blocks
- `.env` files (use `.env.example` instead)
