#!/usr/bin/env bash
# Idempotent dependency setup for the JobSpy API Cloud Agent environment.
# Creates an isolated virtualenv and installs runtime + dev dependencies.
set -euo pipefail

cd "$(dirname "$0")/.."

# The default base image ships Python 3.12 but not the venv module, so ensure it
# is present before creating the virtualenv. Guarded so reruns stay fast.
if ! python3 -c "import ensurepip" >/dev/null 2>&1; then
  sudo apt-get update -qq
  sudo apt-get install -y -qq python3-venv
fi

if [ ! -x ".venv/bin/python" ]; then
  python3 -m venv .venv
fi

.venv/bin/pip install --upgrade pip
.venv/bin/pip install -r requirements-dev.txt

echo "JobSpy API environment ready."
