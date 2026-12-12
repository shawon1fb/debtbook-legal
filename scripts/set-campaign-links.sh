#!/usr/bin/env bash
#
# Add App Store campaign tags to this site's App Store links.
#
#     scripts/set-campaign-links.sh 123456    # 123456 = provider token (pt)
#
# The provider token comes from App Store Connect → Analytics → Acquisition →
# Campaigns → "+". It is the same number for every campaign. Each page gets its
# own campaign name (ct), so App Store Connect shows which page a download
# started from. The tags name the page, never the visitor.
#
# Only links people tap (<a href>) change. JSON-LD keeps the plain URL. Safe to
# run again: existing tags are replaced. Run it, read `git diff`, commit.
# Background: docs/ai-discovery-plan.md, section 6.2.
set -euo pipefail

cd "$(dirname "$0")/.."

PT="${1:-}"
if ! [[ "$PT" =~ ^[0-9]+$ ]]; then
  echo "Usage: scripts/set-campaign-links.sh <provider token, digits only>" >&2
  exit 1
fi

# The exact form App Store Connect generates. Plain links (/app/id…) are matched too.
APP_URL="https://apps.apple.com/app/apple-store/id6771255586"

tag() {
  local file="$1" ct="$2"
  sed -i.bak -E \
    "s#href=\"https://apps.apple.com/app/(apple-store/)?id6771255586(\?[^\"]*)?\"#href=\"${APP_URL}?pt=${PT}\&amp;ct=${ct}\&amp;mt=8\"#g" "$file"
  rm -f "${file}.bak"
  printf '%-40s %-24s %s links\n' "$file" "$ct" "$(grep -c "ct=${ct}&amp;" "$file")"
}

tag index.html                          web-home
tag support.html                        web-support
tag track-money-lent.html               web-track-money-lent
tag loan-interest-partial-payments.html web-loan-interest
tag payment-reminder-messages.html      web-reminder-messages

echo
echo "Review with: git diff"
