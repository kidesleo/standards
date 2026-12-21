#!/usr/bin/env bash
set -euo pipefail

git fetch --quiet origin main
commit="$(git rev-parse origin/main)"
tags="$(git ls-remote --tags origin 'refs/tags/v*')"

if ! git cat-file -e "$commit:.github/workflows/release.yml" 2>/dev/null; then
  echo "release: origin/main has no .github/workflows/release.yml; merge the release setup first" >&2
  exit 1
fi

existing_tag="$(grep "^$commit" <<<"$tags" | cut -f2 | cut -d/ -f3 | sed 's/\^{}$//' | head -1 || true)"
if [ -n "$existing_tag" ]; then
  echo "release: origin/main (${commit:0:7}) is already tagged $existing_tag; if no release appeared, rerun its workflow (gh run list --workflow release.yml)" >&2
  exit 1
fi

"$(dirname "$0")/release-check.sh" "$commit"

names="$(cut -f2 <<<"$tags" | cut -d/ -f3)"
day="v$(date +%Y.%m.%d)"
n=1
while grep -qxF "$day.$n" <<<"$names"; do
  n=$((n + 1))
done
tag="$day.$n"

git push --quiet origin "$commit:refs/tags/$tag"
echo "release: tagged ${commit:0:7} as $tag; the release workflow publishes it"
