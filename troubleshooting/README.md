# TROUBLESHOOTING.md

# Greenbone Vulnerability Management (GVM/OpenVAS)
## Ubuntu 24.04 LTS Source Installation Troubleshooting Guide

This document contains real troubleshooting scenarios, errors, causes, and solutions encountered during the source installation and configuration of GVM/OpenVAS on Ubuntu Server 24.04 LTS.

---

# Part 1 - Build and Dependency Problems

---

# 1. Ubuntu Version Compatibility Issue

## Problem

During installation, different Ubuntu versions can cause dependency and package compatibility problems.

## Environment

```
Ubuntu Server 24.04 LTS
GVM Source Installation
```

## Symptoms

- Package not found
- Dependency conflicts
- Build failures

## Cause

GVM source installation requires compatible libraries and development packages.

## Solution

Verify Ubuntu version:

```bash
lsb_release -a
```

Update system packages:

```bash
sudo apt update
sudo apt upgrade -y
```

Install required build tools:

```bash
sudo apt install build-essential cmake pkg-config git -y
```

---

# 2. Missing Build Dependencies

## Problem

CMake configuration failed because required development libraries were missing.

## Symptoms

Example errors:

```
Could NOT find package
Missing dependency
CMake Error
```

## Cause

Required development packages were not installed before compilation.

## Solution

Install required dependencies:

```bash
sudo apt install \
build-essential \
cmake \
pkg-config \
gcc \
g++ \
flex \
bison \
git \
curl \
wget -y
```

Install additional libraries:

```bash
sudo apt install \
libglib2.0-dev \
libgnutls28-dev \
libgcrypt20-dev \
libxml2-dev \
libxslt1-dev \
libpq-dev \
uuid-dev -y
```

---

# 3. CMake Configuration Failed

## Problem

Source code downloaded successfully but build configuration failed.

## Symptoms

```
CMake Error
Configuring incomplete
```

## Cause

- Missing dependency
- Incorrect build directory
- Previous failed build files

## Solution

Remove old build directory:

```bash
rm -rf build
```

Create fresh build directory:

```bash
mkdir build
cd build
```

Run CMake again:

```bash
cmake ..
```

---

# 4. Make Compilation Failed

## Problem

Compilation stopped during:

```bash
make
```

## Symptoms

```
make: *** Error
Compilation terminated
```

## Cause

- Missing dependency
- Insufficient resources
- Source compatibility issue

## Solution

Check available resources:

```bash
free -h
```

Check disk space:

```bash
df -h
```

Use parallel compilation:

```bash
make -j$(nproc)
```

---

# 5. Library Not Found After Installation

## Problem

GVM components installed but libraries were not detected.

## Symptoms

Example:

```
error while loading shared libraries
```

## Cause

New libraries installed in:

```
/usr/local/lib
```

but system linker cache was not updated.

## Solution

Run:

```bash
sudo ldconfig
```

Verify:

```bash
ldconfig -p | grep gvm
```

---

# 6. Git Repository Branch Problem

## Problem

Source repository cloned successfully but build failed.

## Symptoms

- Missing files
- Unsupported source version
- Compilation errors

## Cause

Wrong branch/version selected.

## Solution

Check available branches:

```bash
git branch -a
```

Check current branch:

```bash
git status
```

Switch required branch:

```bash
git checkout <branch-name>
```

Update source:

```bash
git pull
```

---

# 7. Permission Denied During Installation

## Problem

Error occurred during:

```bash
sudo make install
```

or while accessing installed files.

## Symptoms

```
Permission denied
```

## Cause

Incorrect ownership or restricted directories.

## Solution

Check permissions:

```bash
ls -la /usr/local/
```

Update linker:

```bash
sudo ldconfig
```

Verify installation:

```bash
which gvmd
which gsad
which openvas
```

---

# 8. Clean Rebuild Procedure

## Problem

Previous failed compilation affected new build.

## Solution

Remove old build files:

```bash
rm -rf build
```

Download/update source:

```bash
git pull
```

Create new build:

```bash
mkdir build
cd build
```

Configure:

```bash
cmake ..
```

Compile:

```bash
make -j$(nproc)
```

Install:

```bash
sudo make install
```

Update libraries:

```bash
sudo ldconfig
```

---

## End of Part 1

Next:
# Part 2 - GVMD, PostgreSQL and Database Troubleshooting


# Part 2 - GVMD and PostgreSQL Troubleshooting

---

# 9. GVMD Service Failed to Start

## Problem

After installing GVMD, service start nahi hoti.

## Symptoms

```
gvmd.service failed
Result: exit-code
```

## Check Service Status

```bash
sudo systemctl status gvmd
```

## Check Detailed Logs

```bash
journalctl -u gvmd -f
```

## Common Causes

- PostgreSQL database not configured
- Wrong database user
- Permission issue
- Missing migration

## Solution

Restart PostgreSQL:

```bash
sudo systemctl restart postgresql
```

Restart GVMD:

```bash
sudo systemctl restart gvmd
```

Verify:

```bash
sudo systemctl status gvmd
```

---

# 10. PostgreSQL Database Connection Problem

## Problem

GVMD cannot connect with PostgreSQL database.

## Symptoms

```
database connection failed
```

or

```
could not connect to server
```

## Check PostgreSQL Status

```bash
systemctl status postgresql
```

## Start PostgreSQL

```bash
sudo systemctl start postgresql
```

Enable at Boot:

```bash
sudo systemctl enable postgresql
```

---

# 11. PostgreSQL User and Role Problem

## Problem

GVM database user does not exist.

## Check Existing Users

```bash
sudo -u postgres psql
```

Inside PostgreSQL:

```sql
\du
```

## Create GVM User

```sql
CREATE ROLE gvm WITH LOGIN PASSWORD 'password';
```

Exit:

```sql
\q
```

---

# 12. Database Does Not Exist

## Problem

GVMD cannot find required database.

## Check Databases

```bash
sudo -u postgres psql -l
```

## Create Database

```sql
CREATE DATABASE gvmd OWNER gvm;
```

Verify:

```sql
\l
```

---

# 13. PostgreSQL Permission Error

## Problem

GVMD has no permission to access database.

## Symptoms

```
permission denied
```

## Check Database Ownership

```bash
sudo -u postgres psql -l
```

## Fix Ownership

Inside PostgreSQL:

```sql
ALTER DATABASE gvmd OWNER TO gvm;
```

Exit:

```sql
\q
```

---

# 14. GVMD Database Migration Problem

## Problem

After installation, database schema is not updated.

## Symptoms

```
Database version mismatch
```

## Solution

Run migration:

```bash
sudo -u gvm gvmd --migrate
```

After migration:

```bash
sudo -u gvm gvmd --rebuild
```

Restart service:

```bash
sudo systemctl restart gvmd
```

---

# 15. GVMD User Creation Problem

## Problem

Admin user cannot be created.

## Check Existing Users

```bash
sudo -u gvm gvmd --get-users
```

## Create Administrator

```bash
sudo -u gvm gvmd --create-user=admin
```

## Set Password

```bash
sudo -u gvm gvmd --user=admin --new-password='Password'
```

Verify:

```bash
sudo -u gvm gvmd --get-users
```

---

# 16. GVMD Permission Issues

## Problem

GVMD cannot access required files.

## Check Ownership

```bash
ls -la /var/lib/gvm
```

```bash
ls -la /var/log/gvm
```

## Fix Ownership

```bash
sudo chown -R gvm:gvm /var/lib/gvm
```

```bash
sudo chown -R gvm:gvm /var/log/gvm
```

Restart:

```bash
sudo systemctl restart gvmd
```

---

# 17. PostgreSQL Service Not Running

## Check

```bash
sudo systemctl status postgresql
```

## Restart

```bash
sudo systemctl restart postgresql
```

## Check Active Connections

```bash
sudo -u postgres psql
```

```sql
SELECT version();
```

Exit:

```sql
\q
```

---

# 18. Final GVMD Verification

Check Version:

```bash
gvmd --version
```

Check Users:

```bash
sudo -u gvm gvmd --get-users
```

Check Database:

```bash
sudo -u postgres psql -l
```

Check Service:

```bash
systemctl status gvmd
```

---

## End of Part 2

Next:
# Part 3 - Redis, OSPD-OpenVAS and Scanner Troubleshooting

# Part 3 - Redis, OSPD-OpenVAS and Scanner Troubleshooting

---

# 19. Redis Service Not Running

## Problem

OSPD-OpenVAS Redis se connect nahi kar pa raha.

## Symptoms

```
Redis connection failed
```

or

```
Cannot connect to Redis socket
```

## Check Redis Status

```bash
sudo systemctl status redis-server
```

## Start Redis

```bash
sudo systemctl start redis-server
```

## Enable Redis

```bash
sudo systemctl enable redis-server
```

---

# 20. Redis Connection Verification

## Test Redis

```bash
redis-cli ping
```

Expected Output:

```
PONG
```

Agar PONG nahi aata:

Restart Redis:

```bash
sudo systemctl restart redis-server
```

Dobara check:

```bash
redis-cli ping
```

---

# 21. Redis Socket Missing Problem

## Problem

OSPD OpenVAS socket nahi mil raha.

## Check Redis Runtime Directory

```bash
ls -la /run/redis/
```

Check:

```bash
ls -la /var/run/redis/
```

## Solution

Restart Redis:

```bash
sudo systemctl restart redis-server
```

Restart scanner:

```bash
sudo systemctl restart ospd-openvas
```

---

# 22. OSPD-OpenVAS Service Failed

## Problem

Scanner service start nahi hoti.

## Error Example

```
ospd-openvas.service failed
Result: exit-code
```

## Check Status

```bash
sudo systemctl status ospd-openvas
```

## Check Detailed Logs

```bash
journalctl -u ospd-openvas -f
```

or

```bash
journalctl -xeu ospd-openvas
```

---

# 23. OSPD Auto Restart Loop

## Problem

Service bar bar restart hoti hai.

## Symptoms

```
activating (auto-restart)
```

## Check Failure Reason

```bash
systemctl status ospd-openvas
```

## Reset Failed State

```bash
sudo systemctl reset-failed ospd-openvas
```

Restart:

```bash
sudo systemctl restart ospd-openvas
```

---

# 24. OSPD Permission Problem

## Problem

OSPD required directories access nahi kar pa raha.

## Check Directories

```bash
ls -la /var/lib/openvas
```

```bash
ls -la /var/log/gvm
```

## Fix Ownership

```bash
sudo chown -R gvm:gvm /var/lib/openvas
```

```bash
sudo chown -R gvm:gvm /var/log/gvm
```

Restart:

```bash
sudo systemctl restart ospd-openvas
```

---

# 25. OpenVAS Scanner Not Detected

## Problem

GVMD scanner show nahi karta.

## Check Scanner List

```bash
sudo -u gvm gvmd --get-scanners
```

## Check OSPD Status

```bash
systemctl status ospd-openvas
```

## Restart Scanner

```bash
sudo systemctl restart ospd-openvas
```

Restart Manager:

```bash
sudo systemctl restart gvmd
```

---

# 26. Scanner Connection Verification

## Check Running Processes

```bash
ps aux | grep ospd
```

## Check Listening Services

```bash
sudo ss -tulpn
```

## Verify Scanner

```bash
sudo -u gvm gvmd --get-scanners --verbose
```

---

# 27. OSPD Log Analysis

## Live Logs

```bash
journalctl -u ospd-openvas -f
```

## Last 100 Lines

```bash
journalctl -u ospd-openvas -n 100
```

## System Errors

```bash
journalctl -xe
```

---

# 28. Restart Sequence After Fix

Agar Redis ya Scanner issue solve ho jaye:

Restart order:

## Step 1

```bash
sudo systemctl restart redis-server
```

## Step 2

```bash
sudo systemctl restart ospd-openvas
```

## Step 3

```bash
sudo systemctl restart gvmd
```

## Step 4

```bash
sudo systemctl restart gsad
```

Verify:

```bash
systemctl --failed
```

---

# 29. Complete Scanner Health Check

Run:

```bash
redis-cli ping
```

```bash
systemctl status redis-server
```

```bash
systemctl status ospd-openvas
```

```bash
sudo -u gvm gvmd --get-scanners
```

---

## End of Part 3

Next:
# Part 4 - GSAD Web Interface, Systemd Services and Final Login Problems

# Part 4 - GSAD, Systemd Services and Final Verification Troubleshooting

---

# 30. GSAD Web Interface Not Opening

## Problem

GVM install hone ke baad browser mein web interface open nahi hota.

## URL

```
https://SERVER-IP:9392
```

## Symptoms

- Page cannot be reached
- Connection refused
- GSAD service failed

## Check GSAD Status

```bash
sudo systemctl status gsad
```

## Check Logs

```bash
journalctl -u gsad -f
```

## Restart GSAD

```bash
sudo systemctl restart gsad
```

---

# 31. GSAD Port 9392 Not Listening

## Problem

Web interface ka port active nahi hota.

## Check Port

```bash
sudo ss -tulpn | grep 9392
```

## Check All Listening Ports

```bash
sudo ss -tulpn
```

## Solution

Restart GSAD:

```bash
sudo systemctl restart gsad
```

Verify:

```bash
sudo ss -tulpn | grep 9392
```

---

# 32. GSAD Runtime Directory Permission Problem

## Problem

GSAD service start nahi hoti due to runtime directory permissions.

## Symptoms

```
Permission denied
```

## Check Directory

```bash
ls -la /run/gsad
```

## Create Directory

```bash
sudo mkdir -p /run/gsad
```

## Fix Ownership

```bash
sudo chown -R gvm:gvm /run/gsad
```

Restart:

```bash
sudo systemctl restart gsad
```

---

# 33. Systemd Service Not Loaded

## Problem

Service file create karne ke baad systemd service recognize nahi karta.

## Symptoms

```
Unit gsad.service not found
```

## Reload Systemd

```bash
sudo systemctl daemon-reload
```

Check Services:

```bash
systemctl list-unit-files | grep gvm
```

---

# 34. Systemd Service Enable Problem

## Problem

Services reboot ke baad start nahi hoti.

## Enable Services

```bash
sudo systemctl enable gvmd
```

```bash
sudo systemctl enable gsad
```

```bash
sudo systemctl enable ospd-openvas
```

Verify:

```bash
systemctl is-enabled gvmd
```

---

# 35. GSAD Frontend Files Missing

## Problem

GSAD build complete hai lekin web files missing hain.

## Check Location

```bash
ls -la /usr/local/share/gvm/gsad
```

## Verify Installation

```bash
gsad --version
```

## Reinstall Frontend Files

```bash
sudo make install
```

Then:

```bash
sudo ldconfig
```

Restart:

```bash
sudo systemctl restart gsad
```

---

# 36. Admin Login Problem

## Problem

Web interface open hota hai lekin login issue.

## Check Users

```bash
sudo -u gvm gvmd --get-users
```

## Create Admin User

```bash
sudo -u gvm gvmd --create-user=admin
```

## Set Password

```bash
sudo -u gvm gvmd --user=admin --new-password='Password'
```

Verify:

```bash
sudo -u gvm gvmd --get-users
```

---

# 37. Feed Data Not Available After Login

## Problem

Dashboard open hai lekin vulnerability data nahi aa raha.

## Cause

Feeds synchronize nahi huay.

## Update Feeds

```bash
greenbone-feed-sync
```

Individual updates:

```bash
greenbone-feed-sync --type NVT
```

```bash
greenbone-feed-sync --type SCAP
```

```bash
greenbone-feed-sync --type CERT
```

```bash
greenbone-feed-sync --type GVMD_DATA
```

Restart:

```bash
sudo systemctl restart gvmd
```

---

# 38. Complete Service Restart Sequence

Agar system mein multiple services issue kar rahi hon:

## Step 1

```bash
sudo systemctl restart redis-server
```

## Step 2

```bash
sudo systemctl restart postgresql
```

## Step 3

```bash
sudo systemctl restart ospd-openvas
```

## Step 4

```bash
sudo systemctl restart gvmd
```

## Step 5

```bash
sudo systemctl restart gsad
```

Check:

```bash
systemctl --failed
```

---

# 39. Final GVM Health Verification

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

Check services:

```bash
systemctl status gvmd
```

```bash
systemctl status gsad
```

```bash
systemctl status ospd-openvas
```

---

# 40. Final Installation Checklist

## Database

```bash
sudo -u postgres psql -l
```

## Redis

```bash
redis-cli ping
```

Expected:

```
PONG
```

## Scanner

```bash
sudo -u gvm gvmd --get-scanners
```

## Web Interface

```
https://SERVER-IP:9392
```

---

# Conclusion

The most common GVM/OpenVAS source installation issues were related to:

- Service configuration
- Systemd reload
- Redis connectivity
- PostgreSQL permissions
- File ownership
- Feed synchronization
- Runtime directories
- Scanner registration

Always check service status and logs before applying fixes.

---

## End of Troubleshooting Guide

Greenbone Vulnerability Management (GVM/OpenVAS)  
Ubuntu Server 24.04 LTS Source Installation
