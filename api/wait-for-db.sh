#!/bin/bash
set -e

host="$1"
shift
cmd="$@"

# Attendre PostgreSQL
until pg_isready -h "$host" -p 5432; do
  echo "Attente de la DB ($host)..."
  sleep 2
done

# Lancer la commande
exec $cmd
