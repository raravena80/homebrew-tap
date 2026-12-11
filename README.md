# raravena80/homebrew-tap

Official Homebrew Tap for **Agent-Friendly Cloud & Fleet Infrastructure CLI Tools** (each with structured JSON output, safety guardrails, and a built-in Model Context Protocol `mcp` server).

## Quick Install

```bash
brew tap raravena80/tap
brew install sshrunner ya awsvm
```

Or install individually:

| Formula | Description | Command |
| :--- | :--- | :--- |
| **[`sshrunner`](https://github.com/raravena80/sshrunner)** | Parallel SSH command, script, and file runner with fleet drift diffing (`--diff`), ProxyJump bastion support, canary rollouts, and MCP server | `brew install raravena80/tap/sshrunner` |
| **[`ya`](https://github.com/raravena80/ya)** | Parallel SSH command runner and recursive SCP file/directory copier (`ya scp -r`) with glob filtering, drift diffing, and MCP server | `brew install raravena80/tap/ya` |
| **[`awsvm`](https://github.com/raravena80/awsvm)** | AWS configuration and environment manager with per-directory `.awsvm` overrides (`awsvm local`), `awsvm status`, and MCP server | `brew install raravena80/tap/awsvm` |
