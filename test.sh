#!/bin/sh

body=$(docker exec test-client wget -qO- http://web) || {
  echo "Alpine Linux test-client not reachable" >&2
  exit 1
}

if [ -z "$body" ]; then
  echo "Web server is not online" >&2
  exit 1
fi

echo "Web server is online"
exit 0
