#!/bin/bash
cd /app
source .venv/bin/activate

uvicorn fediiverse.servers.welcome:app --host 0.0.0.0 --port 19827 --log-level error &
uvicorn fediiverse.servers.olv:app --port 19829 --log-level error &
uvicorn fediiverse.servers.img:app --port 19830 --log-level error &

wait -n
exit $?
