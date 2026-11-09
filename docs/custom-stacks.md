# 🛠️ Custom Stacks & Plugins

`krickstart` is designed from the ground up to be extensible. You can define custom infrastructure contracts directly in `krickstart.yaml` or author standalone Python plugins to distribute standard stack templates across teams.

---

## 1. Defining a Custom `krickstart.yaml`

You don't necessarily need a Python package to build custom environments. You can specify services directly in `krickstart.yaml`:

```yaml
project: my-enterprise-api
stack: custom

services:
  api:
    port: 8000
    image: python:3.12-slim
  postgres:
    port: 5432
    db: app_development
    user: postgres
    password: dev_secret_password

lifecycle:
  install: pip install -r requirements.txt
  dev: uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

---

## 2. Authoring a Stack Plugin

To package and share custom stacks with your organization, implement a `StackPlugin` and register it via standard Python entry points.

### Step 1: Implement the `StackPlugin` Protocol

Create a plugin module implementing the required interface:

```python
from __future__ import annotations

from typing import Any, Mapping
from krickstart.plugin import StackPlugin


class MicroservicePlugin(StackPlugin):
    @property
    def name(self) -> str:
        return "company-microservice"

    @property
    def description(self) -> str:
        return "Internal corporate microservice with Postgres and Redis"

    def default_config(self, project_name: str) -> dict[str, Any]:
        return {
            "project": project_name,
            "stack": self.name,
            "services": {
                "postgres": {
                    "port": 5432,
                    "db": f"{project_name}_db",
                    "user": "postgres",
                    "password": "password",
                },
                "redis": {"port": 6379},
            },
        }

    def starter_files(self, config: Mapping[str, Any]) -> dict[str, str]:
        return {
            "main.py": "# Enterprise microservice entrypoint\n",
            "requirements.txt": "fastapi\nuvicorn\npsycopg2-binary\nredis\n",
        }

    def compose_yaml(self, config: Mapping[str, Any]) -> str:
        # Return rendered Compose YAML string
        ...

    def env_file(self, config: Mapping[str, Any]) -> str:
        # Return generated connection string environment file
        ...

    def post_up_hints(self, config: Mapping[str, Any]) -> list[str]:
        return ["API available at http://127.0.0.1:8000"]


plugin = MicroservicePlugin()
```

### Step 2: Register Entry Point in `pyproject.toml`

Expose your plugin via the `krickstart.stacks` entry point group:

```toml
[project.entry-points."krickstart.stacks"]
company-microservice = "my_company_stacks.microservice:plugin"
```

### Step 3: Installation and Discovery

Once published internally or installed in editable mode:

```bash
pip install -e .
```

Your stack will immediately appear in the registry and terminal wizard:

```bash
krickstart list
krickstart create
```
