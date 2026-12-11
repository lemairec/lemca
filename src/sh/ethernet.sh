#!/bin/bash
set -e

rm -rf /etc/NetworkManager/system-connections/*
cp /home/lemca/lemca/network/lemca_ethernet.nmconnection /etc/NetworkManager/system-connections/
cp /home/lemca/lemca/network/lemca_wifi.nmconnection /etc/NetworkManager/system-connections/

chmod 600 /etc/NetworkManager/system-connections/*

nmcli con reload
nmcli con up "lemca_ethernet" || true
nmcli con up "lemca_wifi" || true
