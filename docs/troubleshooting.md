# 🔍 Troubleshooting Guide

Common issues and step-by-step instructions to resolve them.

---

## 🩺 Quick Diagnostic Check

When experiencing any unexpected issue, run the built-in diagnostic tool first:

```bash
krickstart doctor
```

If safe configuration assets (such as `.env.example`) are missing or stale, run with the auto-repair flag:

```bash
krickstart doctor --fix
```

---

## 🐳 Docker & Compose Issues

### "Docker CLI is not installed or not on PATH"
`krickstart` requires Docker and Docker Compose v2 to orchestrate containers.
- **Windows / macOS**: Ensure Docker Desktop is launched and the Docker daemon is fully started.
- **Linux**: Verify the systemd service is active: `sudo systemctl status docker`.
- **Verification**: Run `docker compose version` in your terminal. Ensure Compose v2 is enabled.

### Port Conflicts (e.g. `port is already allocated`)
If a container fails to bind to `127.0.0.1:<port>`:
1. Run pre-flight check to detect occupied ports:
   ```bash
   krickstart doctor
   ```
2. Locate the competing process:
   - **macOS / Linux**: `lsof -i :5432`
   - **Windows**: `netstat -ano | findstr :5432`
3. Adjust the conflicting port in your `krickstart.yaml`:
   ```yaml
   services:
     postgres:
       port: 5433
   ```
4. Restart the environment:
   ```bash
   krickstart up
   ```

---

## 🌳 Git Worktree Collisions

If you maintain multiple worktrees for the same repository and experience host port or Compose project name collisions:

1. Run the worktree inspection command in your checkout directory:
   ```bash
   krickstart worktree
   ```
2. `krickstart` automatically computes a deterministic port offset (e.g. `+900`) and unique project suffix (e.g. `-99f358`) based on the absolute path hash of the worktree.
3. If you want to run standard ports instead of worktree offsets, pass `--no-worktree`:
   ```bash
   krickstart up --no-worktree
   ```

---

## 📄 Configuration & Template Issues

### "krickstart.yaml is missing or invalid"
- Ensure `krickstart.yaml` exists in your root project directory.
- Verify that both `project` and `stack` are defined as non-empty strings.
- Validate YAML indentation:
  ```bash
  krickstart validate
  ```

### Stale Generated Files
If you edited `krickstart.yaml` but changes do not appear in `docker-compose.krickstart.yml` or `.env.krickstart`:
1. Check sync status: `krickstart doctor`
2. Run `krickstart doctor --fix` to regenerate matching compose and environment templates.
3. Or rerun `krickstart up` directly.

---

## 🧹 Complete Reset

If database migrations fail or persistent volumes are corrupted, wipe the environment and recreate it cleanly:

```bash
krickstart cleanup
krickstart up
```
