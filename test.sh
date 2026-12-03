#!/bin/sh

body=$(docker exec test-client wget -qO- http://web) || {
  echo "FAIL" >&2
  exit 1
}

if [ -z "$body" ]; then
  echo "FAIL" >&2
  exit 1
fi

echo "PASS"
exit 0
