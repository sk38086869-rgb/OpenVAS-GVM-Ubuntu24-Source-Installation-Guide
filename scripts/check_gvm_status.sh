#!/bin/bash

echo "Checking GVM Services..."

systemctl status redis-server --no-pager
echo "-----------------------"

systemctl status ospd-openvas --no-pager
echo "-----------------------"

systemctl status gvmd --no-pager
echo "-----------------------"

systemctl status gsad --no-pager
echo "-----------------------"

echo "GVM Status Check Completed"
