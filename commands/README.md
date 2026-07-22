# MASTER_COMMANDS.md

# OpenVAS/GVM Ubuntu 24.04 LTS Source Installation
## Master Command Reference
### Part 1 (Commands 1–50)

---

# PHASE 1 - SYSTEM PREPARATION

### Command 1
```bash
sudo apt update
```

### Command 2
```bash
sudo apt upgrade -y
```

### Command 3
```bash
sudo apt autoremove -y
```

### Command 4
```bash
sudo apt autoclean
```

### Command 5
```bash
sudo reboot
```

---

# PHASE 2 - VERIFY UBUNTU

### Command 6
```bash
lsb_release -a
```

### Command 7
```bash
uname -r
```

### Command 8
```bash
hostnamectl
```

### Command 9
```bash
whoami
```

### Command 10
```bash
pwd
```

---

# PHASE 3 - INSTALL BUILD TOOLS

### Command 11
```bash
sudo apt install -y build-essential
```

### Command 12
```bash
sudo apt install -y cmake
```

### Command 13
```bash
sudo apt install -y pkg-config
```

### Command 14
```bash
sudo apt install -y git
```

### Command 15
```bash
sudo apt install -y gcc g++
```

### Command 16
```bash
sudo apt install -y bison flex
```

### Command 17
```bash
sudo apt install -y wget curl
```

### Command 18
```bash
sudo apt install -y rsync
```

### Command 19
```bash
sudo apt install -y unzip zip
```

### Command 20
```bash
sudo apt install -y vim nano
```

---

# PHASE 4 - REQUIRED LIBRARIES

### Command 21
```bash
sudo apt install -y libglib2.0-dev
```

### Command 22
```bash
sudo apt install -y libgnutls28-dev
```

### Command 23
```bash
sudo apt install -y libgcrypt20-dev
```

### Command 24
```bash
sudo apt install -y libpcap-dev
```

### Command 25
```bash
sudo apt install -y libssh-gcrypt-dev
```

### Command 26
```bash
sudo apt install -y libxml2-dev
```

### Command 27
```bash
sudo apt install -y libxslt1-dev
```

### Command 28
```bash
sudo apt install -y libpq-dev
```

### Command 29
```bash
sudo apt install -y libldap2-dev
```

### Command 30
```bash
sudo apt install -y uuid-dev
```

---

# PHASE 5 - USER VERIFICATION

### Command 31
```bash
id
```

### Command 32
```bash
groups
```

### Command 33
```bash
sudo -v
```

### Command 34
```bash
echo $PATH
```

### Command 35
```bash
env
```

---

# PHASE 6 - DIRECTORY PREPARATION

### Command 36
```bash
mkdir ~/source
```

### Command 37
```bash
mkdir ~/build
```

### Command 38
```bash
mkdir ~/downloads
```

### Command 39
```bash
cd ~/downloads
```

### Command 40
```bash
ls -lah
```

---

# PHASE 7 - NETWORK VERIFICATION

### Command 41
```bash
ping google.com
```

### Command 42
```bash
curl https://github.com
```

### Command 43
```bash
wget --version
```

### Command 44
```bash
git --version
```

### Command 45
```bash
cmake --version
```

---

# PHASE 8 - FINAL CHECK

### Command 46
```bash
gcc --version
```

### Command 47
```bash
g++ --version
```

### Command 48
```bash
make --version
```

### Command 49
```bash
pkg-config --version
```

### Command 50
```bash
df -h
```

---

End of Part 1

Next:
Part 2 (Commands 51–100)
- Download GVM Source
- Clone Repositories
- Build gvm-libs
- Build OpenVAS Scanner

  # MASTER_COMMANDS.md

# Part 2 (Commands 51–100)
## Source Download and GVM-Libs Build


# PHASE 9 - CREATE BUILD ENVIRONMENT

### Command 51
```bash
cd ~/build
```

### Command 52
```bash
ls -la
```

### Command 53
```bash
mkdir -p ~/build/gvm
```

### Command 54
```bash
cd ~/build/gvm
```

---

# PHASE 10 - INSTALL ADDITIONAL DEPENDENCIES

### Command 55
```bash
sudo apt install -y \
libmicrohttpd-dev \
libhiredis-dev \
libevent-dev \
libpopt-dev \
libnet1-dev \
libgpgme-dev
```

### Command 56
```bash
sudo apt install -y \
libjson-glib-dev \
libcjson-dev \
libsqlite3-dev
```

### Command 57
```bash
sudo apt install -y \
python3 \
python3-pip \
python3-venv
```

### Command 58
```bash
python3 --version
```

### Command 59
```bash
pip3 --version
```

---

# PHASE 11 - DOWNLOAD GVM-LIBS SOURCE

### Command 60
```bash
cd ~/build
```

### Command 61
```bash
git clone https://github.com/greenbone/gvm-libs.git
```

### Command 62
```bash
cd gvm-libs
```

### Command 63
```bash
git branch -a
```

### Command 64
```bash
git checkout main
```

### Command 65
```bash
git pull
```

---

# PHASE 12 - VERIFY SOURCE

### Command 66
```bash
ls -la
```

### Command 67
```bash
git status
```

### Command 68
```bash
git log --oneline -5
```

---

# PHASE 13 - BUILD GVM-LIBS

### Command 69
```bash
mkdir build
```

### Command 70
```bash
cd build
```

### Command 71
```bash
cmake ..
```

### Command 72
```bash
make
```

### Command 73
```bash
make -j$(nproc)
```

### Command 74
```bash
sudo make install
```

### Command 75
```bash
sudo ldconfig
```

---

# PHASE 14 - VERIFY GVM-LIBS

### Command 76
```bash
pkg-config --modversion gvm
```

### Command 77
```bash
ldconfig -p | grep gvm
```

### Command 78
```bash
ls /usr/local/lib
```

### Command 79
```bash
ls /usr/local/include
```

---

# PHASE 15 - PERMISSION CONFIGURATION

### Command 80
```bash
sudo groupadd gvm
```

### Command 81
```bash
sudo usermod -aG gvm $USER
```

### Command 82
```bash
groups
```

### Command 83
```bash
sudo chown -R $USER:$USER /usr/local/lib
```

### Command 84
```bash
sudo chown -R $USER:$USER /usr/local/include
```

---

# PHASE 16 - PREPARE OPENVAS BUILD

### Command 85
```bash
cd ~/build
```

### Command 86
```bash
git clone https://github.com/greenbone/openvas-scanner.git
```

### Command 87
```bash
cd openvas-scanner
```

### Command 88
```bash
git branch -a
```

### Command 89
```bash
git status
```

### Command 90
```bash
mkdir build
```

### Command 91
```bash
cd build
```

---

# PHASE 17 - OPENVAS BUILD PREPARATION

### Command 92
```bash
cmake ..
```

### Command 93
```bash
make -j$(nproc)
```

### Command 94
```bash
sudo make install
```

### Command 95
```bash
sudo ldconfig
```

---

# PHASE 18 - CHECK INSTALLATION

### Command 96
```bash
openvas --version
```

### Command 97
```bash
which openvas
```

### Command 98
```bash
ldd $(which openvas)
```

### Command 99
```bash
systemctl --version
```

### Command 100
```bash
echo "GVM Libraries and Scanner build completed"
```

---

## End of Part 2

Next:
Part 3 (Commands 101–150)

Includes:
- GVMD build
- GSAD build
- PostgreSQL setup
- Redis configuration
- Service files
- Systemd configuration

# MASTER_COMMANDS.md

# Part 3 (Commands 101–150)
## GVMD, PostgreSQL, Redis and GSAD Preparation

---

# PHASE 19 - BUILD GVMD (Greenbone Vulnerability Manager)

### Command 101
```bash
cd ~/build
```

### Command 102
```bash
git clone https://github.com/greenbone/gvmd.git
```

### Command 103
```bash
cd gvmd
```

### Command 104
```bash
git branch -a
```

### Command 105
```bash
git status
```

### Command 106
```bash
mkdir build
```

### Command 107
```bash
cd build
```

### Command 108
```bash
cmake ..
```

### Command 109
```bash
make -j$(nproc)
```

### Command 110
```bash
sudo make install
```

### Command 111
```bash
sudo ldconfig
```

---

# PHASE 20 - VERIFY GVMD

### Command 112
```bash
gvmd --version
```

### Command 113
```bash
which gvmd
```

### Command 114
```bash
ldd $(which gvmd)
```

---

# PHASE 21 - INSTALL POSTGRESQL

### Command 115
```bash
sudo apt install postgresql postgresql-contrib -y
```

### Command 116
```bash
sudo systemctl status postgresql
```

### Command 117
```bash
sudo systemctl start postgresql
```

### Command 118
```bash
sudo systemctl enable postgresql
```

---

# PHASE 22 - POSTGRESQL DATABASE CONFIGURATION

### Command 119
```bash
sudo -u postgres psql
```

### Command 120
```sql
CREATE ROLE gvm WITH LOGIN PASSWORD 'password';
```

### Command 121
```sql
CREATE DATABASE gvmd OWNER gvm;
```

### Command 122
```sql
\q
```

---

# PHASE 23 - CHECK DATABASE

### Command 123
```bash
sudo -u postgres psql -l
```

### Command 124
```bash
sudo -u postgres psql -c "\du"
```

---

# PHASE 24 - INSTALL REDIS

### Command 125
```bash
sudo apt install redis-server -y
```

### Command 126
```bash
sudo systemctl status redis-server
```

### Command 127
```bash
sudo systemctl start redis-server
```

### Command 128
```bash
sudo systemctl enable redis-server
```

---

# PHASE 25 - VERIFY REDIS

### Command 129
```bash
redis-cli ping
```

Expected:

```
PONG
```

### Command 130
```bash
redis-cli info
```

---

# PHASE 26 - REDIS SOCKET CHECK

### Command 131
```bash
ls -la /run/redis/
```

### Command 132
```bash
ls -la /var/run/redis/
```

### Command 133
```bash
sudo systemctl restart redis-server
```

---

# PHASE 27 - BUILD GSAD WEB ASSISTANT

### Command 134
```bash
cd ~/build
```

### Command 135
```bash
git clone https://github.com/greenbone/gsad.git
```

### Command 136
```bash
cd gsad
```

### Command 137
```bash
git branch -a
```

### Command 138
```bash
git status
```

### Command 139
```bash
mkdir build
```

### Command 140
```bash
cd build
```

---

# PHASE 28 - COMPILE GSAD

### Command 141
```bash
cmake ..
```

### Command 142
```bash
make -j$(nproc)
```

### Command 143
```bash
sudo make install
```

### Command 144
```bash
sudo ldconfig
```

---

# PHASE 29 - VERIFY GSAD

### Command 145
```bash
gsad --version
```

### Command 146
```bash
which gsad
```

### Command 147
```bash
ls -la /usr/local/bin/gsad
```

---

# PHASE 30 - SERVICE PREPARATION

### Command 148
```bash
sudo systemctl daemon-reload
```

### Command 149
```bash
systemctl list-unit-files | grep gvm
```

### Command 150
```bash
systemctl list-unit-files | grep gsad
```

---

## End of Part 3

Next:
Part 4 (Commands 151–200)

Includes:
- Systemd service files
- OSPD-OpenVAS
- Feed synchronization
- GVMD migration
- Admin user creation
- Scanner registration
- Final verification

- # MASTER_COMMANDS.md

# Part 4 (Commands 151–200)
## OSPD, Feed Sync, GVMD Configuration and Final Verification

---

# PHASE 31 - INSTALL OSPD OPENVAS

### Command 151
```bash
python3 -m pip install ospd
```

### Command 152
```bash
python3 -m pip install ospd-openvas
```

### Command 153
```bash
ospd-openvas --version
```

### Command 154
```bash
which ospd-openvas
```

---

# PHASE 32 - CREATE RUNTIME DIRECTORIES

### Command 155
```bash
sudo mkdir -p /run/ospd
```

### Command 156
```bash
sudo mkdir -p /var/lib/openvas
```

### Command 157
```bash
sudo mkdir -p /var/log/gvm
```

### Command 158
```bash
sudo mkdir -p /var/lib/gvm
```

---

# PHASE 33 - SET PERMISSIONS

### Command 159
```bash
sudo chown -R gvm:gvm /var/lib/gvm
```

### Command 160
```bash
sudo chown -R gvm:gvm /var/lib/openvas
```

### Command 161
```bash
sudo chown -R gvm:gvm /var/log/gvm
```

---

# PHASE 34 - SYSTEMD SERVICE MANAGEMENT

### Command 162
```bash
sudo systemctl daemon-reload
```

### Command 163
```bash
sudo systemctl enable ospd-openvas
```

### Command 164
```bash
sudo systemctl start ospd-openvas
```

### Command 165
```bash
sudo systemctl status ospd-openvas
```

---

# PHASE 35 - OSPD TROUBLESHOOTING

### Command 166
```bash
journalctl -u ospd-openvas -f
```

### Command 167
```bash
journalctl -xeu ospd-openvas
```

### Command 168
```bash
ls -la /run/redis
```

### Command 169
```bash
sudo systemctl restart redis-server
```

### Command 170
```bash
sudo systemctl restart ospd-openvas
```

---

# PHASE 36 - GREENBONE FEED SYNCHRONIZATION

### Command 171
```bash
greenbone-feed-sync --type GVMD_DATA
```

### Command 172
```bash
greenbone-feed-sync --type SCAP
```

### Command 173
```bash
greenbone-feed-sync --type CERT
```

### Command 174
```bash
greenbone-feed-sync --type NVT
```

### Command 175
```bash
greenbone-feed-sync
```

---

# PHASE 37 - GVMD DATABASE MIGRATION

### Command 176
```bash
sudo -u gvm gvmd --migrate
```

### Command 177
```bash
sudo -u gvm gvmd --rebuild
```

### Command 178
```bash
sudo -u gvm gvmd --get-users
```

---

# PHASE 38 - CREATE ADMIN USER

### Command 179
```bash
sudo -u gvm gvmd --create-user=admin
```

### Command 180
```bash
sudo -u gvm gvmd --get-users
```

### Command 181
```bash
sudo -u gvm gvmd --user=admin --new-password='StrongPassword'
```

---

# PHASE 39 - SCANNER CONFIGURATION

### Command 182
```bash
sudo -u gvm gvmd --get-scanners
```

### Command 183
```bash
sudo -u gvm gvmd --get-scanners --verbose
```

### Command 184
```bash
sudo -u gvm gvmd --verify-scanner
```

---

# PHASE 40 - START GVM SERVICES

### Command 185
```bash
sudo systemctl start gvmd
```

### Command 186
```bash
sudo systemctl start gsad
```

### Command 187
```bash
sudo systemctl enable gvmd
```

### Command 188
```bash
sudo systemctl enable gsad
```

---

# PHASE 41 - CHECK ALL SERVICES

### Command 189
```bash
systemctl status gvmd
```

### Command 190
```bash
systemctl status gsad
```

### Command 191
```bash
systemctl status ospd-openvas
```

### Command 192
```bash
systemctl status redis-server
```

### Command 193
```bash
systemctl status postgresql
```

---

# PHASE 42 - FINAL VERIFICATION

### Command 194
```bash
gvm-check-setup
```

### Command 195
```bash
gvmd --version
```

### Command 196
```bash
gsad --version
```

### Command 197
```bash
openvas --version
```

### Command 198
```bash
sudo ss -tulpn | grep 9392
```

### Command 199
```bash
curl -k https://localhost:9392
```

### Command 200
```bash
echo "GVM/OpenVAS Installation Completed Successfully"
```

---

## End of Part 4

Next:
Part 5 (Final Master Cheat Sheet)

Includes:
- Quick fixes
- Error solutions
- Most used commands
- Daily management commands

- # MASTER_COMMANDS.md

# Part 5 (Final Cheat Sheet)
## GVM/OpenVAS Daily Management and Troubleshooting Commands

---

# PHASE 43 - QUICK SERVICE MANAGEMENT

## Start All GVM Services

```bash
sudo systemctl start redis-server
sudo systemctl start postgresql
sudo systemctl start ospd-openvas
sudo systemctl start gvmd
sudo systemctl start gsad
```

---

## Stop All GVM Services

```bash
sudo systemctl stop gsad
sudo systemctl stop gvmd
sudo systemctl stop ospd-openvas
sudo systemctl stop redis-server
```

---

## Restart All GVM Services

```bash
sudo systemctl restart redis-server
sudo systemctl restart ospd-openvas
sudo systemctl restart gvmd
sudo systemctl restart gsad
```

---

# PHASE 44 - SERVICE HEALTH CHECK

```bash
systemctl --failed
```

```bash
systemctl status gvmd
```

```bash
systemctl status gsad
```

```bash
systemctl status ospd-openvas
```

```bash
systemctl status redis-server
```

```bash
systemctl status postgresql
```

---

# PHASE 45 - LOG ANALYSIS

## GVMD Logs

```bash
journalctl -u gvmd -n 100
```

```bash
journalctl -u gvmd -f
```

---

## GSAD Logs

```bash
journalctl -u gsad -n 100
```

```bash
journalctl -u gsad -f
```

---

## OSPD Logs

```bash
journalctl -u ospd-openvas -n 100
```

```bash
journalctl -u ospd-openvas -f
```

---

# PHASE 46 - COMMON ERROR FIXES

## Redis Socket Problem

Check Redis:

```bash
redis-cli ping
```

Expected:

```
PONG
```

Restart Redis:

```bash
sudo systemctl restart redis-server
```

Restart Scanner:

```bash
sudo systemctl restart ospd-openvas
```

---

## Permission Problems

Fix GVM directories:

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

## Database Connection Check

Enter PostgreSQL:

```bash
sudo -u postgres psql
```

List databases:

```sql
\l
```

List users:

```sql
\du
```

Exit:

```sql
\q
```

---

# PHASE 47 - FEED MANAGEMENT

Check feed status:

```bash
greenbone-feed-sync --help
```

Update all feeds:

```bash
greenbone-feed-sync
```

Update vulnerability data:

```bash
greenbone-feed-sync --type NVT
```

Update SCAP:

```bash
greenbone-feed-sync --type SCAP
```

Update CERT:

```bash
greenbone-feed-sync --type CERT
```

Update GVMD Data:

```bash
greenbone-feed-sync --type GVMD_DATA
```

---

# PHASE 48 - USER MANAGEMENT

Show users:

```bash
sudo -u gvm gvmd --get-users
```

Create user:

```bash
sudo -u gvm gvmd --create-user=username
```

Change password:

```bash
sudo -u gvm gvmd --user=username --new-password='password'
```

---

# PHASE 49 - SCANNER MANAGEMENT

Show scanners:

```bash
sudo -u gvm gvmd --get-scanners
```

Check scanner details:

```bash
sudo -u gvm gvmd --get-scanners --verbose
```

---

# PHASE 50 - NETWORK VERIFICATION

Check GVM Web Port:

```bash
sudo ss -tulpn | grep 9392
```

Check all listening ports:

```bash
sudo ss -tulpn
```

Check IP Address:

```bash
ip addr
```

Get Server IP:

```bash
hostname -I
```

---

# PHASE 51 - FILE LOCATION CHECKS

Check binaries:

```bash
which gvmd
```

```bash
which gsad
```

```bash
which openvas
```

Check installation:

```bash
ls /usr/local/bin
```

---

# PHASE 52 - FINAL GVM CHECK

Run:

```bash
gvm-check-setup
```

Version check:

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

# QUICK TROUBLESHOOTING TABLE

| Problem | First Command |
|---|---|
| GSAD not opening | systemctl status gsad |
| GVMD failed | journalctl -u gvmd |
| Scanner failed | systemctl status ospd-openvas |
| Redis error | redis-cli ping |
| Feed issue | greenbone-feed-sync |
| Permission error | chown -R gvm:gvm |
| Database issue | sudo -u postgres psql |
| Port issue | ss -tulpn |

---

# DAILY ADMIN CHECKLIST

```bash
systemctl status gvmd
systemctl status gsad
systemctl status ospd-openvas
redis-cli ping
gvm-check-setup
```

---

# End of MASTER_COMMANDS.md

## Project:
Greenbone Vulnerability Management (GVM/OpenVAS)

## Platform:
Ubuntu Server 24.04 LTS

## Purpose:
Complete source installation, configuration, verification and troubleshooting reference.
