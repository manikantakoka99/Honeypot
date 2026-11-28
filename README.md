# Securing Linux Servers Using Honeypots and IP Blocking

**Objective:** Deploy a honeypot and defensive controls (SSH hardening + automated IP blocking) to detect, analyze, and mitigate SSH brute-force attacks on a public-facing Linux server.

**Lab setup:** Ubuntu Server (victim, 172.16.4.134) and Kali Linux (attacker, 172.16.4.128) on an isolated network.

## Tasks
1. **Deploy honeypot** – real SSH moved to port 2222; Cowrie honeypot (Docker) on port 22.
2. **Harden SSH** – `PermitRootLogin no`, `MaxAuthTries 3`, `LoginGraceTime 30`.
3. **IP blocking** – fail2ban (`jail.local`) plus `block_ssh.sh` writing offenders to `/etc/hosts.deny`.
4. **Analysis** – honeypot logs show weak-credential brute-forcing (root/root, root/password, root/admin, root/123456).

## Deliverables
The three PDFs are the submission deliverables:
- `writeup.pdf`
- `screenshots.pdf`
- `sourcecode.pdf`

Raw sources: `block_ssh.sh`, `jail.local`.
