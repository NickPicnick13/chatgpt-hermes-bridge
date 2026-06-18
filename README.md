# ChatGPT Hermes Bridge

Turn regular ChatGPT into a local Hermes-powered agent through DevSpace.

```text
Regular ChatGPT -> DevSpace MCP -> local shell/workspace -> Hermes CLI -> local agent runtime
```

This is an integration toolkit and setup guide. It is not a Gemini project, not a DevSpace fork, and not a Codex replacement.

## What it does

- Provides a DevSpace control workspace template.
- Provides `bin/hermes-hub` for non-destructive status checks.
- Documents setup, security, troubleshooting, and architecture.
- Gives ready-to-paste prompts for ChatGPT.
- Shows how regular ChatGPT can operate local Hermes commands through DevSpace.

## Roles

ChatGPT is the reasoning interface.

DevSpace is the upstream MCP bridge that exposes local workspace and shell tools.

Hermes is the local runtime reached through local CLI commands.

This toolkit adds routing instructions, templates, and repeatable checks.

## Difference from Codex

Codex is a dedicated coding-agent product/runtime. This project is narrower: regular ChatGPT uses DevSpace local tools and calls Hermes on the user's own machine.

## Install

```bash
git clone https://github.com/NickPicnick13/chatgpt-hermes-bridge.git
cd chatgpt-hermes-bridge
mkdir -p "$HOME/.local/bin"
cp bin/hermes-hub "$HOME/.local/bin/hermes-hub"
chmod +x "$HOME/.local/bin/hermes-hub"
```

Create a control workspace. Example path:

```bash
mkdir -p "$HOME/Documents/Codex/DevSpace_Control"
cp -R templates/DevSpace_Control/. "$HOME/Documents/Codex/DevSpace_Control/"
```

Start DevSpace with local shell tools enabled. On macOS, include `/usr/sbin` and `/sbin` in PATH so `diskutil` and `mount` are visible.

## First ChatGPT prompt

```text
Use DevSpace. Open workspace ~/Documents/Codex/DevSpace_Control.
Read AGENTS.md, CAPABILITIES.md, and ROUTING.md.
Then run hermes-hub status and show the concise result.
```

## Proof of work

The bridge is real only when ChatGPT can run a local command through DevSpace and get Hermes output:

```bash
hermes-hub status
```

## Checks

```bash
bash -n bin/hermes-hub
./bin/hermes-hub status
./scripts/verify.sh
find . -maxdepth 4 -type f | sort
git status --short
```

Before publishing, scan the repository for private machine-specific strings.

## Limitations

- ChatGPT can use only the folders and tools exposed by DevSpace.
- Hermes commands must already be installed locally.
- Reduced DevSpace mode may hide shell or file tools.
- A narrow PATH may hide macOS system utilities.
- This toolkit is not a permissions bypass.
- Risky local operations require explicit user permission.

## Credit

DevSpace remains a separate upstream dependency. This repository is an integration toolkit on top of it. See `NOTICE.md`.
