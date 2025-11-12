#!/bin/bash
set -e

echo "Installing uv..."
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.cargo/bin:$PATH"

echo "Creating virtual environment and installing dependencies..."
uv venv
uv sync

echo "Activating virtual environment..."
source .venv/bin/activate

echo "Setup complete! You can now use the project."
