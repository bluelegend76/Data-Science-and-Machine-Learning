.DEFAULT_GOAL := help
.PHONY: help setup test lint format check lab clean

help:  ## Show this help
	@grep -E '^[a-z-]+:.*##' $(MAKEFILE_LIST) | awk -F':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'

setup:  ## Create the virtualenv, install pinned deps, install git hooks
	uv sync --locked
	uv run pre-commit install

test:  ## Run the test suite
	uv run pytest

lint:  ## Lint (no changes)
	uv run ruff check .

format:  ## Auto-format and apply safe lint fixes
	uv run ruff format .
	uv run ruff check --fix .

check:  ## Everything CI runs: lock check, lint, format check, tests
	uv lock --check
	uv run ruff check .
	uv run ruff format --check .
	uv run pytest

lab:  ## Start JupyterLab
	uv run jupyter lab

clean:  ## Remove caches and build artefacts
	rm -rf .pytest_cache .ruff_cache build dist
	find . -name __pycache__ -type d -prune -exec rm -rf {} +
