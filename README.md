# DNS Spoofing Attack Simulation — Lab

## Overview
This repo contains the lab setup, scripts, and templates for Task 6: DNS Spoofing Attack Simulation.
**Run everything only in an isolated lab network and on machines you own or have permission to test.**

## Topology (example)
- Attacker (Kali): 192.168.56.10
- Victim (Ubuntu/Windows): 192.168.56.20
- Network: Internal VirtualBox network `intnet-spoof`

## Files included
- `fake-site/index.html` — fake web page shown to victim
- `scripts/start_server.sh` — start python HTTP server
- `scripts/start_dnschef.sh` — start DNSChef with example args
- `report.md` — short report template
- `checklist.txt` — demo checklist
- `screenshots/` — placeholder folder (add your screenshots here)
- `README.md` — this file

## Quick reproduce steps
1. Create isolated internal network in VirtualBox and use static IPs.
2. On attacker: run `sudo ./scripts/start_server.sh` in the repo root.
3. On attacker: run `sudo ./scripts/start_dnschef.sh`
4. Poison victim’s DNS via ARP spoofing with Ettercap:
   `sudo ettercap -T -q -M arp:remote /192.168.56.20/ /192.168.56.1/`
5. Visit `http://example.com` on victim and observe the fake page.

## Safety & Legal
This lab is for educational purposes only. Do NOT run these techniques on networks you do not own or have explicit permission to test.

## Author
Prepared by: YOUR NAME (replace with your real name)
