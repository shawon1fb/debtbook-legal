#!/usr/bin/env bash
#
# Count requests from AI assistants and search crawlers in an nginx access log.
#
#     docker logs debtbook-legal-site 2>/dev/null | scripts/ai-traffic.sh
#
# Reads the standard "combined" log format on stdin and prints totals only: no
# IP address is printed or stored. The container's log is lost when the
# container is replaced, so run this before a deploy. User agents can be faked;
# read the numbers as a trend. Background: docs/ai-discovery-plan.md, section 6.3.
set -euo pipefail

awk -F'"' '
  {
    split($2, req, " "); path = req[2]; ref = $4; agent = $6
    if (path == "" || path == "/healthz") next
    split($3, res, " "); if (res[1] != 200 && res[1] != 304) next   # scanners probing for secrets
    query = path; sub(/\?.*/, "", path)

    if (query ~ /utm_source=chatgpt\.com/ || ref ~ /^https?:\/\/(chatgpt\.com|chat\.openai\.com)/) {
      visits[path]++; total++
    }
    n = split("OAI-SearchBot ChatGPT-User GPTBot PerplexityBot Perplexity-User ClaudeBot Claude-User Claude-SearchBot bingbot Googlebot Applebot", bots, " ")
    for (i = 1; i <= n; i++) if (index(agent, bots[i])) { hits[bots[i] "\t" path]++; break }
  }
  END {
    print "People arriving from ChatGPT: " total + 0
    fflush()
    for (p in visits) print "  " visits[p] "\t" p | "sort -rn"
    close("sort -rn")
    print ""
    print "Crawler and assistant requests"
    fflush()
    for (k in hits) print "  " k "\t" hits[k] | "sort"
    close("sort")
  }
'
