#!/bin/bash

echo "Updating System..."

sudo apt update

sudo apt upgrade -y


echo "Installing GVM Build Dependencies..."

sudo apt install -y \
build-essential \
cmake \
pkg-config \
git \
gcc \
g++ \
curl \
wget \
flex \
bison \
libglib2.0-dev \
libgnutls28-dev \
libgcrypt20-dev \
libxml2-dev \
libxslt1-dev \
libpq-dev \
uuid-dev


echo "Dependencies Installation Completed"
