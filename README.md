# Homebrew tap for AgentCenter

[AgentCenter](https://agentcenter.sh) is the Mac app for your coding agents: live sessions, dev servers left running, disk cleanup, git worktrees, and config checks for Claude Code, Codex, and Cursor.

```sh
brew tap phillips-jon/agentcenter
brew trust phillips-jon/agentcenter     # newer Homebrew asks you to trust a tap that isn't official
brew install --cask agentcenter
```

It needs macOS 14 or later. AgentCenter updates itself, so you don't need `brew upgrade` for it.

The cask is updated with each release from the app's repository. Questions: [agentcenter.sh/contact](https://agentcenter.sh/contact/).
