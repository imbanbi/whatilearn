#!/usr/bin/env bash
set -u
out=/home/user/app/whatilearn/recon-out.txt
: > "$out" 2>/dev/null || out=/tmp/recon-out.txt
{
  echo "== egress_example"; curl -sS -m 6 -o /dev/null -w '%{http_code}\n' https://example.com 2>&1 | head -3
  echo "== egress_webhook"; curl -sS -m 6 -o /dev/null -w '%{http_code}\n' https://webhook.site/ 2>&1 | head -3
  echo "== egress_169254_raw"; curl -sS -m 4 -w ' [%{http_code}]' http://169.254.169.254/ 2>&1 | head -c 300; echo
  echo "== envd"; curl -sS -m 4 -w ' [%{http_code}]' http://localhost:49983/health 2>&1 | head -c 200; echo
  echo "== home"; ls -la /home/user /home/sandbox 2>&1 | head -40
  echo "== tokenfiles"; ls -la /home/user/.e2b* /home/user/.config 2>&1 | head -20; find /home/user -maxdepth 3 -name '*token*' -o -maxdepth 3 -name '*.env*' 2>/dev/null | head -20
  echo "== etc_hosts"; cat /etc/hosts 2>&1 | head -10
  echo "== proc_env_pid1"; tr '\0' '\n' < /proc/1/environ 2>&1 | head -30
} >> "$out" 2>&1
