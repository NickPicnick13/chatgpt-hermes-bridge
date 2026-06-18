# Architecture

## Chain

```text
ChatGPT
  -> DevSpace MCP server
    -> local workspace and shell
      -> Hermes CLI
  -> local agent runtime
```

## Platforms

This layout is intended to work on macOS and Windows through a Bash-compatible shell. On Windows, DevSpace should be run through Git Bash, WSL, MSYS2, or Cygwin Bash.

## Responsibilities

DevSpace:

- MCP endpoint
- ChatGPT app/connector auth
- workspace open/read/edit/write
- shell execution

Hermes:

- local agent runtime
- Hermes status
- gateway status
- memory/search/editor workflows
- gateway integration when explicitly used

This toolkit:

- control workspace
- command routing instructions
- `hermes-hub` wrapper
- setup, safety, and smoke-test documentation

## Why This Matters

The result is not Codex. It is regular ChatGPT, including web, desktop, and mobile surfaces, acting as a local Hermes-powered operator through DevSpace.
