#!/bin/bash
# Simple test for greet.sh

fail=0

result=$(./greet.sh Claude)
expected="Hello, Claude!"
if [ "$result" == "$expected" ]; then
  echo "PASS: greet.sh Claude"
else
  echo "FAIL: greet.sh Claude -> got '$result', expected '$expected'"
  fail=1
fi

result=$(./greet.sh)
expected="Hello, World!"
if [ "$result" == "$expected" ]; then
  echo "PASS: greet.sh (no args)"
else
  echo "FAIL: greet.sh (no args) -> got '$result', expected '$expected'"
  fail=1
fi

exit $fail
