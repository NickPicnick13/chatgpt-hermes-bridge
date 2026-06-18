# ChatGPT Hermes Bridge

Bring a Codex-style local workflow to regular ChatGPT.

[![DevSpace upstream](https://img.shields.io/badge/upstream-DevSpace-4f46e5?style=flat-square)](https://github.com/Waishnav/devspace)
[![License](https://img.shields.io/badge/license-MIT-0f766e?style=flat-square)](LICENSE)

```text
ChatGPT
  -> DevSpace MCP
    -> local workspace and shell
      -> Hermes CLI
        -> local agent runtime
```

This repository is an integration toolkit and setup guide. It is not a Gemini project, not a DevSpace fork, and not a Codex replacement.

## What It Does

- Provides a DevSpace control workspace template.
- Provides `bin/hermes-hub` for safe status checks.
- Documents setup, security, troubleshooting, and architecture.
- Gives ready-to-paste prompts for ChatGPT.
- Shows how regular ChatGPT can operate local Hermes commands through DevSpace.

## What Each Piece Does

ChatGPT is the reasoning interface.

DevSpace is the upstream MCP bridge that exposes local workspace and shell tools.

Hermes is the local runtime reached through local CLI commands.

This toolkit adds routing instructions, templates, and repeatable checks.

## Why This Is Not Codex

Codex is a dedicated coding-agent product/runtime. This project is narrower: regular ChatGPT uses DevSpace local tools and calls Hermes on the user's own machine.

## Installation

Clone the repository:

```bash
git clone https://github.com/NickPicnick13/chatgpt-hermes-bridge.git
cd chatgpt-hermes-bridge
```

Install the local helper:

```bash
mkdir -p "$HOME/.local/bin"
cp bin/hermes-hub "$HOME/.local/bin/hermes-hub"
chmod +x "$HOME/.local/bin/hermes-hub"
```

Create the DevSpace control workspace:

```bash
mkdir -p "$HOME/Documents/Codex/DevSpace_Control"
cp -R templates/DevSpace_Control/. "$HOME/Documents/Codex/DevSpace_Control/"
```

Start DevSpace with a full local PATH so macOS tools stay visible to ChatGPT:

```bash
PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$HOME/.local/bin:$PATH"
```

Then start your normal DevSpace server command.

## Connect Your MCP Client

Use the public `/mcp` URL from your DevSpace run. Do not commit the URL or private approval details into this repository.

## What ChatGPT Can Do

Once connected, ChatGPT can open the control workspace and run local checks through DevSpace.

The intended first checks are:

```bash
hermes-hub status
which diskutil || true
which mount || true
diskutil list | head -n 20
mount | head -n 20
```

DevSpace gives ChatGPT tools to:

- read, write, and edit files inside the opened workspace
- search code and inspect directories
- run shell commands for tests, builds, git, and package scripts
- use isolated Git worktrees for parallel coding sessions
- follow project instructions from `AGENTS.md` and `CLAUDE.md`
- discover local agent skills from your skill folders
- show tool cards and optional change summaries in ChatGPT Apps-compatible hosts

## Mental Model

DevSpace is remote access to selected local folders.

You decide which roots are allowed. The MCP client still has powerful local capabilities inside an opened workspace, including shell execution. Treat a connected client like a trusted coding partner with access to your machine.

For a normal ChatGPT coding session:

1. Start your tunnel.
2. Run DevSpace.
3. Connect the MCP client to your public `/mcp` URL.
4. Approve the connection with the Owner password.
5. Ask ChatGPT to open the control workspace first.

## Platform Support

DevSpace supports Linux, macOS, and Windows environments with a Bash-compatible shell.

| Platform | Status | Notes |
| --- | --- | --- |
| Linux | Supported | Requires Node, npm, Git, and Bash. |
| macOS | Supported | Requires Node, npm, Git, and Bash. |
| Windows with Git Bash, WSL, MSYS2, or Cygwin Bash | Supported | Git Bash is the simplest native Windows setup. |
| Windows PowerShell or `cmd.exe` only | Not supported yet | Install Git Bash or use WSL. |

## Proof Of Work

The bridge is real only when ChatGPT can run a local command through DevSpace and get Hermes output:

```bash
hermes-hub status
```

## Repository Layout

```text
bin/hermes-hub
templates/DevSpace_Control/
docs/setup.md
docs/security.md
docs/troubleshooting.md
docs/architecture.md
examples/prompts.md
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
