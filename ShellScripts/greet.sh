#!/bin/bash
# greet.sh - greets the name given as an argument
if [ -z "$1" ]; then
  echo "Usage: ./greet.sh <name>"
  exit 1
fi
echo "Hello, $1! Today is $(date +%A)."
