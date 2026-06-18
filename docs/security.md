# Security

This bridge gives regular ChatGPT local reach through DevSpace. Treat a connected ChatGPT session like a trusted operator on your machine.

## Do Not Publish

- private connection detail
- local credential material
- active remote access endpoints
- local credential files
- private project paths unless intended
- raw command logs containing private data

## Recommended Defaults

- Use allowlisted local roots in DevSpace.
- Keep the control workspace small and explicit.
- Start with status and read-only checks.
- Require explicit user intent for destructive commands.
- Keep DevSpace behind explicit access approval.
- Rotate exposed connection details.

## Runtime Boundary

This project does not add its own authentication layer. DevSpace handles MCP auth and workspace access. Hermes handles its own local runtime. This toolkit only provides wrappers and instructions.

## Windows Boundary

On Windows, keep the same security model. Use Bash-compatible shells such as Git Bash or WSL and keep the allowed roots narrow.
