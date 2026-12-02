#!/bin/sh
# Replace the public resume in Vercel Blob in place. /resume serves it with no
# redeploy (see app/resume/document/route.ts).
#
# Usage: bun run resume:upload path/to/resume.pdf
# Needs: Vercel CLI logged in, repo linked (`vercel link --project portfolio`),
# and the Blob store connected to the Development environment.
set -eu

pathname=ruttansh-resume.pdf # must match resume.assetUrl in src/config/portfolioContent.ts

pdf=${1:?usage: bun run resume:upload <path/to/resume.pdf>}
case "$pdf" in /*) ;; *) pdf="${INIT_CWD:-$PWD}/$pdf" ;; esac
[ -f "$pdf" ] || { echo "No such file: $pdf" >&2; exit 1; }
[ "$(head -c 5 "$pdf")" = "%PDF-" ] || { echo "Not a PDF: $pdf" >&2; exit 1; }

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT INT TERM

cd "$(git rev-parse --show-toplevel)"
vercel env pull "$tmp/dev.env" --environment=development --yes >/dev/null
set -a
. "$tmp/dev.env"
set +a

vercel blob put "$pdf" \
  --pathname "$pathname" \
  --access public \
  --force \
  --content-type application/pdf \
  --cache-control-max-age 60
