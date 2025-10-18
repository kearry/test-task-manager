.PHONY: help init install dev test build clean

help:
	@echo "ASF Project Commands"
	@echo "  make init    - Initialize venv"
	@echo "  make install - Install dependencies"
	@echo "  make dev     - Run development"
	@echo "  make test    - Run tests"
	@echo "  make build   - Build project"
	@echo "  make clean   - Clean temporary files"

init:
	python -m venv venv
	source venv/bin/activate && pip install -r requirements.txt

install:
	pip install -r requirements.txt

dev:
	@echo "Starting development..."

test:
	pytest tests/ --cov=src

build:
	@echo "Building..."

clean:
	find . -type d -name __pycache__ -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete
	rm -rf .pytest_cache .coverage htmlcov
