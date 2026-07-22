# GVM/OpenVAS Troubleshooting Guide

This document contains common errors, causes, and solutions encountered during Greenbone Vulnerability Management (GVM/OpenVAS) source installation on Ubuntu Server 24.04 LTS.

---

# 1. OSPD-OpenVAS Service Failed

## Error

```
ospd-openvas.service failed
```

## Check Status

```bash
sudo systemctl status ospd-openvas
```

## Check Logs

```bash
journalctl -u ospd-openvas -f
```

## Possible Causes

- Redis connection issue
- Permission problem
- Missing socket
- Wrong service configuration

## Solution

Restart Redis:

```bash
sudo systemctl restart redis-server
```

Restart OSPD:

```bash
sudo systemctl restart ospd-openvas
```

---

# 2. Redis Socket Error

## Error

```
Cannot connect to Redis socket
```

## Check Redis

```bash
redis-cli ping
```

Expected:

```
PONG
```

## Fix

```bash
sudo systemctl restart redis-server
```

Verify:

```bash
ls -la /run/redis/
```

---

# 3. GSAD Web Interface Not Opening

## Problem

Browser cannot access:

```
https://IP_ADDRESS:9392
```

## Check Service

```bash
systemctl status gsad
```

## Check Port

```bash
sudo ss -tulpn | grep 9392
```

## Restart

```bash
sudo systemctl restart gsad
```

---

# 4. GVMD Service Failed

## Check Status

```bash
systemctl status gvmd
```

## Logs

```bash
journalctl -u gvmd -f
```

## Fix

Restart database:

```bash
sudo systemctl restart postgresql
```

Restart GVMD:

```bash
sudo systemctl restart gvmd
```

---

# 5. PostgreSQL Permission Error

## Check PostgreSQL

```bash
systemctl status postgresql
```

## Enter Database

```bash
sudo -u postgres psql
```

Check users:

```sql
\du
```

Check database:

```sql
\l
```

---

# 6. Feed Synchronization Failed

## Problem

Feed update does not complete.

## Command

```bash
greenbone-feed-sync
```

## Solution

Run individual feeds:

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

# 7. Permission Denied Error

## Fix Ownership

```bash
sudo chown -R gvm:gvm /var/lib/gvm
```

```bash
sudo chown -R gvm:gvm /var/log/gvm
```

```bash
sudo chown -R gvm:gvm /var/lib/openvas
```

---

# 8. Scanner Not Found

## Check Scanner

```bash
gvmd --get-scanners
```

## Restart Scanner

```bash
sudo systemctl restart ospd-openvas
```

## Restart Manager

```bash
sudo systemctl restart gvmd
```

---

# 9. Library Not Found After Installation

## Problem

GVM binary cannot find libraries.

## Solution

Run:

```bash
sudo ldconfig
```

Check:

```bash
ldconfig -p | grep gvm
```

---

# 10. Build Failed During Compilation

## Check Dependencies

```bash
sudo apt update
```

Install missing packages:

```bash
sudo apt install -f
```

Clean Build:

```bash
rm -rf build
```

Rebuild:

```bash
mkdir build
cd build
cmake ..
make -j$(nproc)
```

---

# 11. Check Complete Installation

Run:

```bash
gvm-check-setup
```

Version:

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

# General Debugging Commands

View logs:

```bash
journalctl -xe
```

Check failed services:

```bash
systemctl --failed
```

Check processes:

```bash
ps aux | grep gvm
```

Check ports:

```bash
sudo ss -tulpn
```

---

# Conclusion

Most GVM/OpenVAS installation problems are related to:

- Redis configuration
- PostgreSQL permissions
- Service configuration
- Library paths
- File ownership
- Feed synchronization

Always check service status and logs before applying fixes.
