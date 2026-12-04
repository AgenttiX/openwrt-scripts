# AGENTS.md

## Repository description
This linux-scripts repository contains various scripts
for configuring OpenWRT devices.

## Commands
- Install dependencies: `uv sync`
- Upgrade locked dependency versions: `uv lock --upgrade`
- Run tests: `uv run pytest`
- Python lint: `uv run ruff check`
- Type checking: `uv run pyrefly check`
- Type coverage checking: `uv run pyrefly coverage check`
- Bash lint: `shellcheck <filename.sh>`

## Environment
- Target platform: OpenWRT, primarily Banana Pi BPI-R4
- Development platform: Kubuntu 26.04
- Python version: 3.13+
