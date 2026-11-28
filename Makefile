.DEFAULT_GOAL := check
.PHONY: sync format lint test check build

sync:
	uv sync --locked

format:
	uv run ruff format .

lint:
	uv run ruff format --check .
	uv run ruff check .

test:
	uv run pytest

check: lint test

build:
	uv build --force-pep517
