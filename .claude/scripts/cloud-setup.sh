#!/usr/bin/env bash
# Setup script for Claude Code cloud environments.
#
# Paste this file into the environment's "Setup script" field on claude.ai/code
# (or load it with "Choose file"). It runs once before Claude Code starts and
# its result is cached, so put VM-level installs here, not per-deck installs.
#
# Requirements from the docs: exit 0, finish in about five minutes.

set -u

# Japanese fonts so that PDF/PNG exports (Marp, Slidev, etc.) render Japanese text.
apt-get update -y >/dev/null 2>&1 || true
apt-get install -y --no-install-recommends fonts-noto-cjk fonts-noto-color-emoji >/dev/null 2>&1 || true

exit 0
