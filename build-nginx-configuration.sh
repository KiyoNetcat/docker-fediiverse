#!/bin/bash
cd /app
source .venv/bin/activate
python3 build-nginx-configuration.py
