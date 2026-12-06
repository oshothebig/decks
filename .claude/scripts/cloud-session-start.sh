#!/usr/bin/env bash
# SessionStart hook (see .claude/settings.json).
#
# In cloud sessions, installs each deck's npm dependencies so Claude can build
# or preview decks right away. Locally it does nothing.
# Note: threads in a Claude project do not run repository hooks; there, ask
# Claude to run this script by hand.

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

root="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"

# Install npm dependencies for every deck (a top-level directory with
# package.json), so Claude can build or preview any deck right away.
# A stamp file records the hashes of package.json and package-lock.json;
# decks whose files are unchanged since the last install are skipped to keep
# session start fast. npm ci is used when a lockfile exists so the installed
# versions match the lockfile exactly.
# Install npm dependencies for every deck (a top-level directory with
# package.json), so Claude can build or preview any deck right away.
# A stamp file records the hashes of package.json and package-lock.json;
# decks whose files are unchanged since the last install are skipped to keep
# session start fast. npm ci is used when a lockfile exists so the installed
# versions match the lockfile exactly.
for pkg in "$root"/*/package.json; do
  [ -f "$pkg" ] || continue
  dir="$(dirname "$pkg")"
  lock="$dir/package-lock.json"
  stamp="node_modules/.cloud-session-start.sha256"

  # Skip when package.json and the lockfile are unchanged since the last install.
  if (cd "$dir" && sha256sum --check --status "$stamp" 2>/dev/null); then
    continue
  fi
  rm -f "$dir/$stamp"

  echo "Installing dependencies in ${dir#"$root"/}" >&2
  if [ -f "$lock" ]; then
    cmd=(npm ci --no-audit --no-fund)
  else
    cmd=(npm install --no-audit --no-fund)
  fi
  if (cd "$dir" && "${cmd[@]}" >&2); then
    files=(package.json)
    [ -f "$lock" ] && files+=(package-lock.json)
    (cd "$dir" && mkdir -p node_modules && sha256sum "${files[@]}" > "$stamp") || true
  fi
done

exit 0
