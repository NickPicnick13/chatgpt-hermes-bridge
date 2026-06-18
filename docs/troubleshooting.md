# Troubleshooting

## ChatGPT cannot connect

Reconnect the DevSpace integration, restart the local DevSpace server, and use the new MCP endpoint from the current server run.

## Session expired after restart

After restarting DevSpace, reconnect ChatGPT to the new active endpoint and reopen the control workspace.

## `diskutil` or `mount` missing on macOS

DevSpace was likely started with a narrow PATH. Restart it with `/usr/sbin` and `/sbin` included.

Check:

```bash
which diskutil || true
which mount || true
```

## Minimal tool mode

If ChatGPT can open a workspace but cannot run shell commands or edit files, DevSpace is probably running with a reduced tool set. Restart DevSpace with the full local runtime enabled.

## Windows shell commands fail

DevSpace shell execution requires Bash-compatible tooling on Windows.

Use one of:

- Git Bash
- WSL
- MSYS2
- Cygwin Bash

Native PowerShell and `cmd.exe` are not supported for DevSpace shell execution yet.

## Hermes commands missing

Check PATH from the DevSpace shell:

```bash
which codex-hermes || true
which hermes-check || true
which hermes || true
```

Install or expose the Hermes CLI commands in the PATH used by DevSpace.

## Wrong workspace opened

Open the control workspace first, read `AGENTS.md`, then open the actual project workspace if needed.

## Proof-of-work check

Run this through ChatGPT via DevSpace:

```bash
hermes-hub status
```

If it prints Hermes command availability and local health output, the bridge is working.
