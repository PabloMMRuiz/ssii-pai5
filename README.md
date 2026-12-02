# SSII PAI-5 Docker laboratory

This repository contains the attacker side of an isolated classroom pentesting
laboratory. A vulnerable target service will be added separately.

## Safety boundary

- The Compose network is internal and has no Internet route at runtime.
- No host ports are published.
- The attacker is connected only to the `ssii-pai5-lab` network.
- Do not connect unrelated containers or third-party systems to this network.

The image build needs Internet access to download packages from Kali repositories.
The default build uses a direct Kali mirror to avoid inconsistent responses from
the rotating mirror service. It can be changed with `KALI_MIRROR` in `.env`.

## Start the attacker

From PowerShell:

```powershell
Copy-Item .env.example .env
.\scripts\lab.ps1 build
.\scripts\lab.ps1 up
.\scripts\lab.ps1 shell
```

The attacker uses `172.28.5.10`. Add future target services to the `lab` network
and assign addresses from `172.28.5.0/24` without reusing that address.

Useful lifecycle commands:

```powershell
.\scripts\lab.ps1 status
.\scripts\lab.ps1 logs
.\scripts\lab.ps1 down
```

## Tools

The core image includes Nmap, Nikto, WhatWeb, SearchSploit, Gobuster, ffuf,
Hydra, John the Ripper, SQLmap, Netcat, tcpdump, curl, and common shell tools.

Metasploit is optional because it materially increases image size and build time.
To include it, set this before building:

```dotenv
INSTALL_METASPLOIT=true
```

Rebuild the attacker after changing that value.

## Evidence

- `/workspace` maps to `attacker/workspace/` for scripts and working files.
- `/evidence` maps to `evidence/` for scan output, transcripts, and screenshots.
- On first startup, the container records its distribution and tool versions in
  `evidence/attacker-environment.txt`.
- The complete installed-package manifest is written to
  `evidence/attacker-packages.tsv` for exact reproducibility.

Prefer commands that save their output directly, for example:

```bash
nmap -sV -oA /evidence/01-service-scan TARGET_IP
script -a /evidence/02-session.txt
```
