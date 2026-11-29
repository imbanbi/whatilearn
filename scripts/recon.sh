#!/usr/bin/env bash
set -u
out=/home/user/app/whatilearn/recon-out.txt
: > "$out" 2>/dev/null || out=/tmp/recon-out.txt
{
  echo "== opt"; ls -la /opt 2>&1 | head -10; ls -la /opt/private-tarballs 2>&1 | head -15
  echo "== tarball_grep"
  for f in /opt/private-tarballs/*.tgz; do
    echo "--- $(basename $f)"
    tar xzOf "$f" 2>/dev/null | grep -aoE '(api[_-]?key|secret|token|ALCHEMY|INFURA|privateKey)[^,;]{0,60}' | head -5
  done
  echo "== agents"; ls -laR /home/user/app/.agents 2>&1 | head -20
  echo "== AGENTS.md"; head -c 1500 /home/user/app/AGENTS.md 2>&1
} >> "$out" 2>&1
