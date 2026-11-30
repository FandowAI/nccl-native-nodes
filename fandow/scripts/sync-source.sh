#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
branch=fandow/production-pairfix
[[ "$(git branch --show-current)" == "$branch" && -z "$(git status --porcelain)" ]]
exec 9>"$(git rev-parse --git-path fandow-sync.lock)"
flock -n 9 || exit 0
GIT_TERMINAL_PROMPT=0 git fetch --no-tags "${1:-origin}" "refs/heads/$branch"
git -c core.hooksPath=/dev/null merge --ff-only FETCH_HEAD
git rev-parse HEAD
