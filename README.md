# Samba Lab – Ubuntu 24.04 LTS

This repository contains the exact working configuration and commands I used to build a functional Samba server on Ubuntu 24.04 LTS.

**VM Environment**
- Ubuntu 24.04 (kernel 6.17)
- Hostname: testbed
- IP: 192.168.0.114

**Shares**
- /srv/samba/public (guest access)
- /srv/samba/private (user: testbed)

## Usage
Clone the repo and run:

```bash
git clone https://github.com/<your-username>/samba-lab.git
cd samba-lab
./setup_samba.sh
