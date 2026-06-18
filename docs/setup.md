# Setup

This guide sets up the bridge:

```text
ChatGPT -> DevSpace MCP -> local shell/workspace -> Hermes CLI -> local agent runtime
```

## Requirements

- Node `>=20.12 <27`
- npm
- Git
- Bash
- a public HTTPS URL that forwards to the local DevSpace server

## 1. Install DevSpace

Install DevSpace from its upstream project. This repository does not vendor DevSpace and does not copy DevSpace source code.

## 2. Install Hermes locally

Hermes should already work from your terminal. A typical setup exposes:

```bash
codex-hermes
hermes-check
```

## 3. Clone this repository

```bash
git clone https://github.com/NickPicnick13/chatgpt-hermes-bridge.git
cd chatgpt-hermes-bridge
```

## 4. Install `hermes-hub` into PATH

```bash
mkdir -p "$HOME/.local/bin"
cp bin/hermes-hub "$HOME/.local/bin/hermes-hub"
chmod +x "$HOME/.local/bin/hermes-hub"
```

Verify:

```bash
hermes-hub status
```

## 5. Create the DevSpace control workspace

Choose your own path. Example:

```bash
mkdir -p "$HOME/Documents/Codex/DevSpace_Control"
cp -R templates/DevSpace_Control/. "$HOME/Documents/Codex/DevSpace_Control/"
```

This is only an example path. Use any local path allowed by your DevSpace configuration.

## 6. Start DevSpace in full-runtime mode

The exact command depends on your DevSpace installation. The important requirements are:

- shell execution is available
- the control workspace can be opened
- DevSpace receives a useful `PATH`
- macOS includes `/usr/sbin` and `/sbin` in `PATH`

Example macOS environment:

```bash
PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$HOME/.local/bin:$PATH"
```

Windows supported shells:

- Git Bash
- WSL
- MSYS2
- Cygwin Bash

Windows PowerShell and `cmd.exe` are not enough for DevSpace shell execution.

Then start DevSpace using your normal DevSpace server command.

Why the macOS system paths matter:

- `diskutil` is normally in `/usr/sbin/diskutil`.
- `mount` is normally in `/sbin/mount`.
- If the runtime PATH is too small, ChatGPT may not see those commands through DevSpace.

## 7. Connect ChatGPT to DevSpace

Connect ChatGPT to the MCP URL shown by DevSpace. Do not publish that URL or commit it into this repository.

## 8. First ChatGPT Prompt

```text
Use DevSpace. Open workspace ~/Documents/Codex/DevSpace_Control.
Read AGENTS.md, CAPABILITIES.md, and ROUTING.md.
Then run hermes-hub status and show the concise result.
```

Change the path if your control workspace is somewhere else.

## 9. Smoke Test From ChatGPT

```bash
hermes-hub status
which diskutil || true
which mount || true
diskutil list | head -n 20
mount | head -n 20
```

Expected result:

- `hermes-hub status` prints the bridge chain and command availability.
- Hermes commands are found when Hermes is installed correctly.
- On macOS, `diskutil` resolves from `/usr/sbin`.
- On macOS, `mount` resolves from `/sbin`.

## 10. Repository Verification

From the repository root:

```bash
bash -n bin/hermes-hub
./bin/hermes-hub status
./scripts/verify.sh
```
