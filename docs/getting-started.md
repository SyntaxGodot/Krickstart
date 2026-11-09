# 🚀 Getting Started with Krickstart

Welcome to `krickstart`! This guide will take you from installation to your first running development stack in minutes.

## 1. Prerequisites

Before getting started, make sure you have:
- **Python 3.10+**
- **Docker Desktop** or Docker Engine with Docker Compose v2 (`docker compose version`)

## 2. Installation

Install `krickstart` using your preferred Python package or tool manager:

```bash
# Recommended: Isolated CLI application via pipx
pipx install krickstart

# Or with uv:
uv tool install krickstart

# Or standard pip:
pip install krickstart
```

## 3. Creating Your First Stack

The fastest way to get started is using the interactive terminal wizard:

```bash
krickstart create
```

Or initialize a specific stack directly from the command line:

```bash
krickstart init fastapi-postgres --name billing-api
```

**What happens next?**
1. `krickstart` generates a clean, declarative `krickstart.yaml` file in your workspace.
2. Safe starter files (such as `main.py` and `requirements.txt`) are created if not already present.

## 4. Pre-flight Diagnostics

Before starting containers, run the doctor command to verify Docker Compose availability and detect any local host port collisions:

```bash
krickstart doctor
```

If any safe generated template (such as `.env.example`) is missing, use the auto-repair flag:

```bash
krickstart doctor --fix
```

## 5. Launching the Environment

Once your configuration is validated, start your environment in detached mode:

```bash
krickstart up
```

`krickstart` will:
- Atomically generate `docker-compose.krickstart.yml` with health checks, persistent volumes, and loopback isolation (`127.0.0.1`).
- Populate `.env.krickstart` with auto-wired connection URLs (`DATABASE_URL`, `REDIS_URL`, etc.).
- Start the Docker Compose services in the background.

To preview generated assets without starting Docker, use:

```bash
krickstart up --dry-run
```

## 6. Inspecting and Logging

Check service health and port mappings:

```bash
krickstart status
```

Stream live container logs:

```bash
krickstart logs --follow
```

Or view logs for a specific service:

```bash
krickstart logs postgres
```

## 7. Working with Git Worktrees

If you develop on multiple feature branches simultaneously using Git worktrees, inspect the computed worktree port offset and project suffix:

```bash
krickstart worktree
```

## 8. Stopping and Cleaning Up

To stop services while keeping your database volumes intact:

```bash
krickstart down
```

To wipe containers, delete volumes, and remove generated files for a completely clean slate:

```bash
krickstart cleanup
```
