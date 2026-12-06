#!/usr/bin/env bash
# SessionStart hook (see .claude/settings.json).
#
# Runs at the start of every cloud session. Add per-session setup here when it
# becomes necessary. Locally it does nothing.
# Note: threads in a Claude project do not run repository hooks; there, ask
# Claude to run this script by hand.

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

exit 0
