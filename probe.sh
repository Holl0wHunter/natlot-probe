#!/bin/bash
set -uo pipefail
A=https://apim.prd.natlot.be
say(){ echo; echo "### $*"; }
say "baseline GET statistics"
curl -sS -m 25 --compressed -o /tmp/a.out -D /tmp/a.hdr -w 'code=%{http_code} size=%{size_download}\n' "$A/api/v1/draw-games/statistics?game-names=Lotto"
head -c 200 /tmp/a.out; echo
say "response headers"
grep -iE '^(HTTP/|server|via|x-|cache|content-type)' /tmp/a.hdr | head -15
say "POST login (dummy creds)"
curl -sS -m 25 --compressed -X POST -H 'Content-Type: application/json' -H 'Origin: https://www.loterie-nationale.be' \
  --data '{"siteId":"17","clientId":"LnbInteractiveMobileApp","resourceOwnerCredentials":{"USERNAME":"probe@example.org","PASSWORD":"x"}}' \
  -o /tmp/b.out -D /tmp/b.hdr -w 'code=%{http_code} size=%{size_download}\n' "$A/api/v1/oauth/login"
head -c 400 /tmp/b.out; echo
grep -iE '^(HTTP/|content-type|access-control)' /tmp/b.hdr | head -8
