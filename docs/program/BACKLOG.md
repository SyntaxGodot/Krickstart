# Backlog

Priority order reflects audit findings and project deliverables.

| ID | Severity | Effort | Status | Summary |
| --- | --- | --- | --- | --- |
| DEV-001 | High | S | Done | Fix repository hygiene: `.gitignore` omissions, ignore build outputs and cache artifacts. |
| DEV-002 | High | S | Done | Establish Python support policy: support Python 3.10+ and update metadata/CI to match. |
| DEV-003 | High | M | Done | Restore CI quality gate health: Ruff formatting, Black checks, mypy configuration, and typed YAML stubs. |
| DEV-004 | High | M | Done | Make `krickstart.yaml` validation contract explicit and backward-compatible; add versioning strategy. |
| DEV-005 | Medium | M | Done | Add test coverage capture and real baseline in CI so metrics are recorded and tracked over time. |
| DEV-006 | Medium | S | Done | Clarify public docs and examples around generated files, `.env.example`, and safe local-only credentials. |
| DEV-007 | Medium | M | Done | Create a maintained release + security posture baseline (CONTRIBUTING, SECURITY, release docs, workflow review). |
| DEV-008 | Low | S | Done | Review integration test coverage beyond mocked CLI path and add stack conformance checks. |
| DEV-009 | Low | S | Done | Add stronger CI/CD actions: coverage uploads, packaging/build checks, and dependency-audit stages. |
| DEV-010 | Low | S | In Progress | Merge or retire redundant workflow files once the main pipeline is accepted and stable. |
