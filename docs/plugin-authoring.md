# Plugin Authoring

A stack plugin is a Python package that exports a `StackPlugin` instance through
Python entry points.

## Minimal Plugin Example

```python
from __future__ import annotations

from typing import Any, Mapping
from krickstart.plugin import StackPlugin


class AcmeStack(StackPlugin):
    @property
    def name(self) -> str:
        return "acme-postgres"

    @property
    def description(self) -> str:
        return "Acme service with PostgreSQL"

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
                }
            },
        }

    def compose_yaml(self, config: Mapping[str, Any]) -> str:
        return "services: {}\n"

    def env_file(self, config: Mapping[str, Any]) -> str:
        return "DATABASE_URL=postgresql://postgres:password@localhost:5432/acme_db\n"

    def post_up_hints(self, config: Mapping[str, Any]) -> list[str]:
        return ["Acme service is ready for development."]


plugin = AcmeStack()
```

## Packaging

Use a package name such as `krickstart-stack-acme` and declare the entry point in
`pyproject.toml`:

```toml
[project]
name = "krickstart-stack-acme"
dependencies = ["krickstart>=1.2"]

[project.entry-points."krickstart.stacks"]
acme-postgres = "acme_krickstart:plugin"
```

After installation (`pip install -e .`), `krickstart list` discovers the plugin
automatically. The entry-point key is a distribution identifier;
`StackPlugin.name` is the stable value users put in `krickstart.yaml`. They
should normally match.
