#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "pandas-ai: pin numpy<2; install test deps incl pytest-mock/pytest-env/streamlit + optional llm deps"
python -m pip install --upgrade pip
python -m pip install -e . || true
python -m pip install "numpy<2" pytest pytest-mock pytest-env streamlit "google-generativeai>=0.1.0rc2,<0.2" "langchain>=0.0.199,<0.0.200"
python -m pytest -q
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
