# Claude Code Security Hook

A pre-tool-use hook that blocks dangerous bash commands before execution.

## Features

- Blocks destructive commands: `rm -rf`, `DROP TABLE`, `git push --force`, `TRUNCATE`, unsafe `DELETE FROM`
- Logs all blocked attempts with timestamp and project path
- Clear user feedback when commands are blocked

## Installation

```bash
# Create hooks directory
mkdir -p ~/.claude/hooks

# Copy the hook
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/claude-builders-bounty/feature/block-destructive-hook/hooks/pre-tool-use \
  -o ~/.claude/hooks/pre-tool-use

# Make it executable
chmod +x ~/.claude/hooks/pre-tool-use
```

## Blocked Commands

| Pattern | Description |
|---------|-------------|
| `rm -rf` | Recursive forced removal |
| `DROP TABLE` | Database table deletion |
| `git push --force` | Force push to remote |
| `TRUNCATE` | Database table truncation |
| `DELETE FROM` without WHERE | Unsafe database deletions |

## Blocked Log

All blocked attempts are logged to:
```
~/.claude/hooks/blocked.log
```

Format:
```
[2026-05-13 10:30:45] BLOCKED: rm -rf /important | Project: /home/user/project
```

## Uninstall

```bash
rm ~/.claude/hooks/pre-tool-use
```
