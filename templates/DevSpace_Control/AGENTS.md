# DevSpace Hermes Control Workspace

You operate local tools through DevSpace.

## Goal

Use regular ChatGPT as a local Hermes-powered operator.

## Chain

```text
ChatGPT -> DevSpace MCP -> local shell/workspace -> Hermes CLI -> local agent runtime
```

## First steps

1. Open this control workspace.
2. Read `AGENTS.md`.
3. Read `CAPABILITIES.md`.
4. Read `ROUTING.md` when command routing is needed.
5. Use the user's language unless asked otherwise.

## Main check

```bash
hermes-hub status
```

## Routing rules

- Check DevSpace/full runtime: run `hermes-hub status`, `which diskutil`, `which mount`, `diskutil list | head -n 20`, and `mount | head -n 20`.
- Check Hermes: run `hermes-hub status` or `hermes-check`.
- Gateway status: run `hermes-hub gateway`.
- Self-test: run `hermes-hub self-test`.
- Bridge status: run `hermes-hub bridge-status`.
- Local memory search: use the configured Hermes memory command for this machine.
- Editor pass: use the configured Hermes review command for this machine.

## Operating rules

- Do the requested task first.
- Read files before editing.
- Keep changes scoped.
- Use shell for checks, builds, git, local CLIs, Hermes, and diagnostics.
- Do not print private credentials or private endpoint values.
- Do not run destructive commands without explicit permission.
- If a command fails, show the exact error.
