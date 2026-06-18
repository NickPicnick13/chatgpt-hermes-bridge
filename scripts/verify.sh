#!/usr/bin/env bash
set -euo pipefail

printf '== syntax ==\n'
bash -n bin/hermes-hub

printf '\n== bridge status ==\n'
./bin/hermes-hub status

printf '\n== required files ==\n'
for file in \
  README.md \
  LICENSE \
  NOTICE.md \
  .gitignore \
  bin/hermes-hub \
  templates/DevSpace_Control/AGENTS.md \
  templates/DevSpace_Control/CAPABILITIES.md \
  templates/DevSpace_Control/ROUTING.md \
  templates/DevSpace_Control/CHATGPT_MEMORY.md \
  docs/setup.md \
  docs/security.md \
  docs/troubleshooting.md \
  docs/architecture.md \
  examples/prompts.md
  do
    test -f "$file"
    printf 'OK %s\n' "$file"
  done

printf '\n== file list ==\n'
find . -maxdepth 4 -type f | sort
