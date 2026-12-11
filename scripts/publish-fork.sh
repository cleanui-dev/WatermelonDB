#!/bin/sh
# Builds and publishes @cleanuidev/watermelondb to npm (fork-only, not part of upstream)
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
# Versions like 0.28.1-cleanui.1 are prereleases, which npm won't tag `latest` implicitly.
# Default to `latest` so plain installs get the fork; pass --tag to override.
case " $* " in
  *" --tag "*|*" --tag="*) npm publish --access public "$@" ;;
  *) npm publish --access public --tag latest "$@" ;;
esac
