#!/bin/bash
curl -sS -m 20 -o /tmp/o -w 'code=%{http_code} size=%{size_download}\n' "https://apim.prd.natlot.be/api/v1/draw-games/statistics?game-names=Lotto"
head -c 120 /tmp/o; echo
curl -sS -m 20 -o /tmp/s -w 'site=%{http_code} size=%{size_download}\n' "https://www.loterie-nationale.be/"
head -c 80 /tmp/s; echo
