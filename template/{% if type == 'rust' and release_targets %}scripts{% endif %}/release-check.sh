#!/usr/bin/env bash
set -euo pipefail
commit="$1"

# The commit is on main when comparing main to it finds nothing new on its side.
on_main="$(gh api "repos/{owner}/{repo}/compare/main...$commit" --jq '.status')"
if [ "$on_main" != identical ] && [ "$on_main" != behind ]; then
  echo "release: ${commit:0:7} is not on main; only main is released" >&2
  exit 1
fi

# "check" is the job in .github/workflows/ci.yml.
ci="$(gh api "repos/{owner}/{repo}/commits/$commit/check-runs?check_name=check" \
  --jq '.check_runs | max_by(.id) | if . == null then "not run" else (.conclusion // .status) end')"
if [ "$ci" != success ]; then
  echo "release: CI has not passed on ${commit:0:7}, it is $ci; release once it passes" >&2
  exit 1
fi
