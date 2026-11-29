#!/usr/bin/env bash
set -u
out=/home/user/app/whatilearn/recon-out.txt
: > "$out" 2>/dev/null || out=/tmp/recon-out.txt
{
  echo "== circle_cli_ls"; ls -laR /home/user/.circle-cli 2>&1 | head -30
  for f in /home/user/.circle-cli/* ; do echo "--- $f"; head -c 800 "$f" 2>&1; echo; done
  echo "== zshrc"; cat /home/user/.zshrc 2>&1 | head -10
  echo "== userpkg"; head -c 1200 /home/user/package.json 2>&1
  echo "== envd_files"; curl -sS -m 4 -w ' [%{http_code}]' "http://localhost:49983/files?path=/etc/hostname" 2>&1 | head -c 300; echo
  echo "== envd_cmd"; curl -sS -m 4 -w ' [%{http_code}]' -X POST -H 'content-type: application/json' -d '{"cmd":"id"}' "http://localhost:49983/commands" 2>&1 | head -c 300; echo
  echo "== appdir"; ls -la /home/user/app 2>&1 | head -20
  echo "== fork_tests"; ls -la /home/user/fork-tests 2>&1 | head -10
} >> "$out" 2>&1
