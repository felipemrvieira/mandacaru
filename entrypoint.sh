#!/bin/bash
set -e

echo "Waiting for Postgres..."

until pg_isready -h db -U postgres > /dev/null 2> /dev/null; do
  echo "Postgres is unavailable - sleeping"
  sleep 1
done

echo "Postgres is up - running migrations..."

bundle exec rails db:create db:migrate

echo "Starting Rails server..."

exec "$@"
