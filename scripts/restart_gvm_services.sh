#!/bin/bash

echo "Restarting GVM Services..."

sudo systemctl restart redis-server

sudo systemctl restart ospd-openvas

sudo systemctl restart gvmd

sudo systemctl restart gsad

echo "All GVM Services Restarted"

systemctl --failed
