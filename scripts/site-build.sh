#!/usr/bin/env bash
# Assembles the project website from site/ into one folder ready for GitHub Pages.
# The images come from docs/assets (shared with the README), the touch icon from the
# app's icon set, and the site's address is filled in here so a custom domain only
# needs SITE_URL changed.
#
#   scripts/site-build.sh [out-dir]          default out-dir: target/site
#   SITE_URL=https://example.org scripts/site-build.sh
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="${1:-$root/target/site}"
export SITE_URL="${SITE_URL:-https://peritotr.github.io/lewide}"
SITE_URL="${SITE_URL%/}"
# The path part of the address (/lewide/ on github.io, / on a custom domain), used
# by the 404 page, which is served at any depth and so cannot use relative links.
path="$(printf '%s' "$SITE_URL" | sed -E 's#^[a-z]+://[^/]+##')"
export SITE_BASE="${path%/}/"
export SITE_LASTMOD="$(git -C "$root" log -1 --format=%cs -- site 2>/dev/null || true)"
[ -n "$SITE_LASTMOD" ] || SITE_LASTMOD="$(date +%F)"

rm -rf "$out"
mkdir -p "$out/media"
cp -R "$root/site/." "$out/"
cp "$root/docs/assets/social-preview.png" "$out/media/"
cp -R "$root/docs/assets/screenshots" "$out/media/"
cp "$root/src-tauri/icons/128x128@2x.png" "$out/apple-touch-icon.png"

find "$out" -type f \( -name '*.html' -o -name '*.xml' -o -name '*.txt' \) -print0 |
  xargs -0 perl -pi -e 's/\{\{SITE\}\}/$ENV{SITE_URL}/g; s/\{\{BASE\}\}/$ENV{SITE_BASE}/g; s/\{\{LASTMOD\}\}/$ENV{SITE_LASTMOD}/g'

if grep -rl '{{' "$out" --include='*.html' --include='*.xml' --include='*.txt'; then
  echo "site-build: placeholders left in the files above" >&2
  exit 1
fi
echo "site-build: $out ($SITE_URL)"
