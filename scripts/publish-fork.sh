#!/bin/sh
# Builds and publishes @cleanui/watermelondb to npm (fork-only, not part of upstream)
# Usage: ./scripts/publish-fork.sh [--dry-run] [--tag next]
set -e

cd "$(dirname "$0")/.."

branch=$(git branch --show-current)
if [ "$branch" != "cleanui" ]; then
  echo "Refusing to publish from '$branch' (expected 'cleanui')" >&2
  exit 1
fi
if [ -n "$(git status --porcelain --untracked-files=no)" ]; then
  echo "Working tree has uncommitted changes - commit or stash first" >&2
  exit 1
fi

yarn build
cp FORK_README.md dist/README.md
cd dist
npm publish --access public "$@"
