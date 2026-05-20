#!/usr/bin/env bash
set -euo pipefail
VENV=".venv"
PYTHON=${1:-python3}

if [ ! -d "$VENV" ]; then
  echo "Creating virtual environment at $VENV..."
  $PYTHON -m venv "$VENV"
else
  echo "Virtual environment $VENV already exists."
fi

PYEXE="$VENV/bin/python"
if [ ! -x "$PYEXE" ]; then
  echo "Python executable not found in $VENV. Ensure venv was created or pass a valid python interpreter as first arg." >&2
  exit 1
fi

"$PYEXE" -m pip install --upgrade pip setuptools wheel

if [ -f requirements.txt ]; then
  echo "Installing requirements from requirements.txt..."
  "$PYEXE" -m pip install -r requirements.txt
  "$PYEXE" -m ipykernel install --user --name calculator-venv --display-name "Python (calculator .venv)"
  echo "Kernel 'Python (calculator .venv)' installed for Jupyter."
else
  echo "requirements.txt not found; install packages manually or create the file." >&2
fi
