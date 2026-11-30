default:
    @just --list

# Install Python development dependencies and all extras.
install:
    uv sync --all-extras --upgrade

# Format the Python source and tests.
fmt:
    uv run ruff format

# Apply formatting and automatic lint fixes before committing.
fix:
    uv run ruff format
    uv run ruff check --fix .

# Run Ruff lint checks.
lint:
    uv run ruff check .

# Check types with ty.
typecheck:
    uv run ty check .

# Run the test suite.
test:
    uv run pytest

# Run all Python checks.
check: lint typecheck test

# Run CI checks with GitHub Actions annotations and reports.
ci-lint:
    uv run ruff check --output-format=github .

ci-typecheck:
    uv run ty check --output-format=github .

ci-test:
    uv run pytest --cov --junitxml=junit.xml -o junit_family=legacy

# Run the lowest-dependency compatibility test suite in CI.
ci-lowest-test:
    uv run --no-sync pytest

# Install documentation dependencies from package-lock.json.
docs-install:
    npm ci

# Build the documentation site.
docs-build:
    npm run build

# Serve the built documentation site.
web:
    npm run web

# Build and serve the documentation site.
docs:
    npm run docs
