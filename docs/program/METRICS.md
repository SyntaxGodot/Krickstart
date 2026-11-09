# Metrics baseline

## Observed at audit time (2026-11-09)

- Test count: 73 passed (`pytest -q`)
- Coverage: not yet measured; coverage configuration is present in CI
- CLI startup time: < 400 ms (`krickstart --help` from the project venv)
- Ruff status: passed (`python -m ruff check .`)
- Ruff format status: passed (`python -m ruff format --check .`)
- Mypy status: passes with current type stubs
- Stack count: 10 built-in stacks
- Supported platforms: Linux, macOS, Windows (as declared by CI matrix)
- Supported Python versions in CI: 3.10, 3.11, 3.12, 3.13

## Quality gate summary

| Check | Tool | Status |
| :--- | :--- | :---: |
| Lint | `ruff check .` | ✅ Green |
| Format | `ruff format --check .` | ✅ Green |
| Type check | `mypy` | ✅ Green |
| Unit tests | `pytest -q` | ✅ 73 passed |
| Dev script | `python scripts/dev.py check` | ✅ Green |

## CI/CD enhancement snapshot

- Primary CI workflow includes concurrency, coverage upload, package build validation, and dependency auditing.
- Coverage is configured via `pytest --cov=krickstart --cov-report=term-missing --cov-report=xml`.
- Build artifact upload is enabled for release verification.
- Dev script (`scripts/dev.py`) runs lint, format, type check, and tests in a single command.

## Current interpretation

The project has a strong and consistent quality gate. All linting, formatting, typing, and functional tests pass. The next phase should focus on increasing test coverage metrics and integrating coverage reporting into the CI dashboard.
