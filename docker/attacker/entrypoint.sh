#!/usr/bin/env bash
set -euo pipefail

mkdir -p /workspace /evidence

if [[ ! -f /evidence/attacker-environment.txt ]]; then
  {
    echo "Captured: $(date --iso-8601=seconds)"
    echo "Hostname: $(hostname)"
    echo "Distribution: $(. /etc/os-release && echo "$PRETTY_NAME")"
    echo
    echo "Tool versions"
    echo "-------------"
    nmap --version | head -n 1
    nikto -Version 2>&1 | head -n 1 || true
    whatweb --version 2>&1 | head -n 1 || true
    gobuster --version 2>&1 | head -n 1 || true
    ffuf -V 2>&1 | head -n 1 || true
    sqlmap --version 2>&1 | head -n 1 || true
    hydra -h 2>&1 | head -n 1 || true
    john --list=build-info 2>/dev/null | grep -m 1 '^Version:' || true
    tcpdump --version 2>&1 | head -n 1 || true
    python3 --version 2>&1 | head -n 1 || true
    dpkg-query -W -f='Exploit-DB package: ${Version}\n' exploitdb 2>/dev/null || true
    if command -v msfconsole >/dev/null 2>&1; then
      msfconsole --version 2>&1 | head -n 1 || true
    else
      echo "Metasploit: not installed (optional build argument)"
    fi
  } > /evidence/attacker-environment.txt

  dpkg-query -W -f='${binary:Package}\t${Version}\n' \
    | sort > /evidence/attacker-packages.tsv
fi

exec "$@"

