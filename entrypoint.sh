#!/bin/bash
set -e

# Evita error de PID existente (de contenedores anteriores)
rm -f tmp/pids/server.pid

# Ejecuta el comando principal del contenedor (Rails, Sidekiq, etc.)
exec "$@"
