#!/usr/bin/env bash
set -eou pipefail

echo "--- Cleaning up Traefik and Logs ---"

sudo rm -rf traefik/certs/production.json
sudo rm -rf traefik/certs/smallstep.json
sudo rm -rf traefik/certs/staging.json
sudo rm -rf log/*
sudo rm -rf step/*

echo "Done!"
