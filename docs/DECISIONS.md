# Architecture decisions

## ADR-001: Python support floor is 3.10+

- Status: accepted
- Date: 2026-10-10

### Decision

Support Python 3.10 and newer, and stop claiming Python 3.9 compatibility.

### Why

- Python 3.9 is end-of-life and no longer a safe baseline for a tool intended for sustained team adoption.
- The repository's CI matrix already targets Python 3.10, 3.11, and 3.12, which indicates the project is already effectively running on 3.10+.
- A single supported lower bound reduces compatibility and testing drift without blocking the tool's practical use.

### Consequences

- The package metadata and docs explicitly declare `>=3.10` rather than `>=3.9`.
- CI is aligned to the same floor and validated on every supported version.
- Changes rely on modern Python capabilities without maintaining an EOL runtime.

## ADR-002: `krickstart.yaml` remains the public contract and preserves backward compatibility

- Status: accepted
- Date: 2026-10-10

### Decision

`krickstart.yaml` is the primary configuration contract. Legacy `devspeed.yaml` configurations are supported via backwards compatibility aliases. Any future schema change must be guarded by a `version` field, migration guidance, and explicit validation errors.

### Why

Configuration files are source-of-truth files that users commit to their repos; breaking them silently would be a high-risk maintenance decision.

### Consequences

- Existing configs continue to work unless they intentionally opt into a later schema version.
- Future schema changes require docs, a migration path, and strong CLI-level validation.
- The tool prefers clear errors (`ConfigValidationError`) over silent coercion when invalid config is detected.

## ADR-003: Git worktree support with deterministic port offsets

- Status: accepted
- Date: 2026-11-01

### Decision

Provide native Git worktree detection and deterministic port offsetting (`krickstart worktree` and `krickstart.worktree` module) so developers can run parallel development branches concurrently without Docker container port collisions.

### Why

- Modern Git workflows heavily use `git worktree` for fast context-switching and feature development.
- Without deterministic port and project offsets, secondary worktrees fail to launch due to port conflicts with primary worktree services.

### Consequences

- Worktrees are detected by inspecting the `.git` path (file pointer vs. directory).
- A 4-character deterministic hash of the worktree path is computed to uniquely suffix project names.
- Port offsets (default: +100 per secondary worktree) prevent binding conflicts across parallel active branches.
