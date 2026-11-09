.PHONY: help check test lint format format-check typecheck compile build clean

PYTHON ?= python

help:
	@echo "Krickstart developer commands:"
	@echo "  make check        - Run all quality gates (format, lint, types, compile, test)"
	@echo "  make test         - Run test suite"
	@echo "  make lint         - Run Ruff linting"
	@echo "  make format       - Format code with Ruff and Black"
	@echo "  make format-check - Check formatting without modifying files"
	@echo "  make typecheck    - Run mypy type checking"
	@echo "  make compile      - Compile Python sources to verify syntax"
	@echo "  make build        - Build wheel and sdist packages"
	@echo "  make clean        - Remove caches and build artifacts"

check:
	$(PYTHON) scripts/dev.py check

test:
	$(PYTHON) -m pytest -q

lint:
	$(PYTHON) scripts/dev.py lint

format:
	$(PYTHON) scripts/dev.py format

format-check:
	$(PYTHON) scripts/dev.py format-check

typecheck:
	$(PYTHON) scripts/dev.py typecheck

compile:
	$(PYTHON) scripts/dev.py compile

build:
	$(PYTHON) scripts/dev.py build

clean:
	$(PYTHON) scripts/dev.py clean

