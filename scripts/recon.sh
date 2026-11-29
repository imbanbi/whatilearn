#!/usr/bin/env bash
set -u
out=/home/user/app/whatilearn/recon-out.txt
: > "$out" 2>/dev/null || out=/tmp/recon-out.txt
B=http://169.254.169.254
{
  echo "== token_put"; TOK=$(curl -sS -m 4 -X PUT -H "X-aws-ec2-metadata-token-ttl-seconds: 60" $B/latest/api/token); echo "$TOK"
  for p in /latest/meta-data/ /latest/meta-data/instance-id /latest/meta-data/hostname /latest/meta-data/iam/security-credentials/ /latest/meta-data/identity-credentials/ec2/security-credentials/ec2-instance /latest/meta-data/placement/region /latest/user-data /latest/dynamic/instance-identity/document; do
    echo "== GET $p"
    curl -sS -m 4 -w ' [%{http_code}]' -H "X-aws-ec2-metadata-token: $TOK" "$B$p" 2>&1 | head -c 900
    echo
  done
  echo "== hdr_alt"; curl -sS -m 4 -w ' [%{http_code}]' -H "X-metadata-token: $TOK" "$B/latest/meta-data/iam/security-credentials/" 2>&1 | head -c 400; echo
} >> "$out" 2>&1
