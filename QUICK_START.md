# GVM/OpenVAS Quick Start Guide

## Greenbone Vulnerability Management (GVM)
## Ubuntu Server 24.04 LTS Source Installation

This quick start guide provides a short overview for installing and verifying GVM/OpenVAS from source.

For complete commands and troubleshooting, see:

- MASTER_COMMANDS.md
- TROUBLESHOOTING.md
- Complete Installation Guide PDF

---

# 1. System Requirements

## Operating System

```
Ubuntu Server 24.04 LTS
```

## Minimum Requirements

```
CPU: 2 Cores
RAM: 4 GB+
Storage: 40 GB+
Internet Connection
Sudo Access
```

---

# 2. Update System

```bash
sudo apt update
sudo apt upgrade -y
```

---

# 3. Install Build Dependencies

```bash
sudo apt install -y \
build-essential \
cmake \
pkg-config \
git \
gcc \
g++ \
curl \
wget
```

Install required libraries:

```bash
sudo apt install -y \
libglib2.0-dev \
libgnutls28-dev \
libgcrypt20-dev \
libxml2-dev \
libxslt1-dev \
libpq-dev \
uuid-dev
```

---

# 4. Download Source Code

Create build directory:

```bash
mkdir ~/build
cd ~/build
```

Download components:

```
gvm-libs
openvas-scanner
gvmd
gsad
```

---

# 5. Build Order

Follow this order:

```
1. gvm-libs
        |
        ↓
2. openvas-scanner
        |
        ↓
3. gvmd
        |
        ↓
4. gsad
```

After every installation:

```bash
sudo ldconfig
```

---

# 6. Configure PostgreSQL

Install:

```bash
sudo apt install postgresql postgresql-contrib -y
```

Start service:

```bash
sudo systemctl start postgresql
```

Verify:

```bash
systemctl status postgresql
```

---

# 7. Configure Redis

Install:

```bash
sudo apt install redis-server -y
```

Start:

```bash
sudo systemctl start redis-server
```

Test:

```bash
redis-cli ping
```

Expected:

```
PONG
```

---

# 8. Synchronize Feeds

Update vulnerability data:

```bash
greenbone-feed-sync
```

Individual feeds:

```bash
greenbone-feed-sync --type NVT
```

```bash
greenbone-feed-sync --type SCAP
```

```bash
greenbone-feed-sync --type CERT
```

---

# 9. Database Migration

Run:

```bash
sudo -u gvm gvmd --migrate
```

Rebuild database:

```bash
sudo -u gvm gvmd --rebuild
```

---

# 10. Create Administrator User

Create user:

```bash
sudo -u gvm gvmd --create-user=admin
```

Set password:

```bash
sudo -u gvm gvmd --user=admin --new-password='Password'
```

Verify:

```bash
sudo -u gvm gvmd --get-users
```

---

# 11. Start Services

Start:

```bash
sudo systemctl start ospd-openvas
sudo systemctl start gvmd
sudo systemctl start gsad
```

Enable:

```bash
sudo systemctl enable ospd-openvas
sudo systemctl enable gvmd
sudo systemctl enable gsad
```

---

# 12. Verify Installation

Run:

```bash
gvm-check-setup
```

Check versions:

```bash
gvmd --version
```

```bash
gsad --version
```

```bash
openvas --version
```

---

# 13. Access Web Interface

Open browser:

```
https://SERVER-IP:9392
```

Login:

```
Username:
admin

Password:
Your configured password
```

---

# 14. If Any Problem Occurs

Check services:

```bash
systemctl --failed
```

Check logs:

```bash
journalctl -xe
```

GVM services:

```bash
systemctl status gvmd
systemctl status gsad
systemctl status ospd-openvas
```

For detailed solutions:

See:

```
TROUBLESHOOTING.md
```

---

# Project Documentation

Complete Documentation:

```
Complete_GVM_OpenVAS_Installation_and_Troubleshooting_Guide.pdf
```

Command Reference:

```
MASTER_COMMANDS.md
```

Troubleshooting:

```
TROUBLESHOOTING.md
```

---

# Version

```
Version 2.0
```

# Platform

```
Ubuntu Server 24.04 LTS
```

# Project

```
Greenbone Vulnerability Management (GVM/OpenVAS)
```
