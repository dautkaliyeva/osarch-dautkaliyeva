#!/usr/bin/env bash
set -euo pipefail

# Usage: ./bandit.sh <level>
# Connects to the OverTheWire Bandit server as a specified level.

if [ $# -ne 1 ]; then
    echo "Usage: $0 <level>" >&2
    exit 1
fi

level="$1"

if ! [[ "$level" =~ ^[0-9]+$ ]]; then
    echo "Error: The level must be a number." >&2
    exit 1
fi

user="bandit${level}"
echo "Connecting as $user..."
ssh -p 2220 "${user}@bandit.labs.overthewire.org"

