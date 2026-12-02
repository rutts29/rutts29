#!/bin/sh
# Deploy the committed site to Vercel. Pushing to GitHub does not deploy.
#
# Usage: bun run deploy          preview deployment of HEAD
#        bun run deploy --prod   production; HEAD must be main and match origin/main
#
# Only committed files are uploaded (a `git archive` of HEAD), so local .env
# files, build output and other untracked files never reach Vercel.
set -eu

cd "$(git rev-parse --show-toplevel)"

[ -f .vercel/project.json ] || {
  echo "Not linked to Vercel. Run: vercel link --project portfolio" >&2
  exit 1
}
[ -z "$(git status --porcelain)" ] || {
  echo "Commit or stash your changes first; only committed files are deployed." >&2
  exit 1
}

prod=
if [ "${1:-}" = "--prod" ]; then
  prod=--prod
  [ "$(git branch --show-current)" = main ] || {
    echo "Production deploys come from main." >&2
    exit 1
  }
  git fetch -q origin main
  [ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] || {
    echo "main does not match origin/main. Push or pull first." >&2
    exit 1
  }
fi

sha=$(git rev-parse HEAD)
ref=$(git branch --show-current)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT INT TERM

git archive "$sha" | tar -x -C "$tmp"
mkdir "$tmp/.vercel"
cp .vercel/project.json "$tmp/.vercel/"

cd "$tmp"
vercel deploy $prod --yes \
  --meta gitCommitSha="$sha" \
  --meta gitCommitRef="$ref"
