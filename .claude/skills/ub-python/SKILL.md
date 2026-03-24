---
name: ub-python
description: >
  Python best practices (latest stable). Use when writing, reviewing, or debugging
  Python code. Covers typing, boundary validation, structured error handling,
  and pytest/ruff/mypy workflows. Auto-activates on .py files.
allowed-tools: Read, Bash, Grep, Glob
---

# ub-python — Python Best Practices

## Typing (Required)

```python
# Always annotate public functions
def get_user(user_id: int) -> User | None: ...

# Use dataclasses or Pydantic for data shapes
from dataclasses import dataclass

@dataclass(frozen=True)
class UserId:
    value: int

# Prefer TypeAlias for complex types
from typing import TypeAlias
UserId: TypeAlias = int
```

## Boundary Validation

Validate at the entry point — trust nothing from outside:

```python
from pydantic import BaseModel, field_validator

class CreateUserRequest(BaseModel):
    name: str
    email: str

    @field_validator("email")
    @classmethod
    def validate_email(cls, v: str) -> str:
        if "@" not in v:
            raise ValueError("Invalid email")
        return v.lower()
```

## Structured Error Handling

```python
# Custom typed exceptions
class UserNotFoundError(Exception):
    def __init__(self, user_id: int) -> None:
        super().__init__(f"User {user_id} not found")
        self.user_id = user_id

# Never swallow silently
try:
    user = get_user(user_id)
except UserNotFoundError:
    logger.warning("User lookup failed", extra={"user_id": user_id})
    raise  # or return a typed Result
```

## Tooling Workflow

```bash
# Always use uv
uv add <package>
uv run python script.py

# Lint + format
ruff check . --fix
ruff format .

# Type check
mypy src/

# Test
pytest -v --tb=short
pytest --cov=src --cov-report=term-missing  # coverage
```

## Testing (pytest)

```python
import pytest

def test_get_user_returns_none_when_not_found():
    result = get_user(user_id=9999)
    assert result is None

def test_create_user_raises_on_invalid_email():
    with pytest.raises(ValueError, match="Invalid email"):
        CreateUserRequest(name="Alice", email="not-an-email")
```

## Rules

- All public functions are typed
- Use `uv` — never `pip install` directly
- Run `ruff check` and `mypy` before finishing
- 80%+ test coverage on business logic
- Prefer `dataclass` or Pydantic over plain dicts for structured data

## References

- See [references/async.md](references/async.md) for async patterns
- See [references/project-structure.md](references/project-structure.md) for layout
