#!/usr/bin/env bash
set -uo pipefail
source "$(dirname "$0")/../test-helpers.sh"
[[ -z "${SYNAPSE_API_KEY:-}" ]] && echo "Set SYNAPSE_API_KEY" && exit 1
BASE_URL="http://localhost:4010"

echo "Installing..."
cd "$(dirname "$0")"
bundle install --quiet > /dev/null 2>&1

echo "Starting Rails server on port 4010..."
bundle exec bin/rails server -p 4010 > /dev/null 2>&1 &
SERVER_PID=$!
trap "kill $SERVER_PID 2>/dev/null; wait $SERVER_PID 2>/dev/null" EXIT

wait_for_server "$BASE_URL" 20 || exit 1
echo "Server ready. Running tests..."
run_tests_standard
print_results
