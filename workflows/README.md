# Claude Weekly Dev Summary Workflow

Automated weekly developer summary using n8n and Claude API.

## Overview

This workflow runs every Friday at 5 PM and generates a narrative summary of your GitHub repository's activity for the week.

## Features

- ⏰ **Weekly Schedule**: Runs every Friday at 17:00
- 📊 **Data Collection**: Fetches commits, closed issues, and merged PRs
- 🤖 **AI Summary**: Uses Claude API to generate a narrative summary
- 📢 **Discord Delivery**: Sends summary to Discord webhook

## Setup (5 Steps)

### 1. Import Workflow

1. Open n8n dashboard
2. Click "Import from File"
3. Select `claude-weekly-summary.json`

### 2. Configure Environment Variables

In n8n, go to **Settings → Variables** and add:

| Variable | Description | Example |
|----------|-------------|---------|
| `GITHUB_REPO` | GitHub repository | `anthropics/claude-code` |
| `ANTHROPIC_API_KEY` | Anthropic API key | `sk-ant-...` |
| `DISCORD_WEBHOOK` | Discord webhook URL | `https://discord.com/api/webhooks/...` |
| `LANGUAGE` | Summary language | `EN` or `FR` |

### 3. Configure GitHub Token (Optional)

For private repos, add authentication:
1. Create a GitHub Personal Access Token
2. Add to HTTP Request nodes:
   ```
   Authorization: Bearer {your_token}
   ```

### 4. Activate Workflow

Toggle the workflow status to "Active"

### 5. Test

Click "Test Workflow" to verify it works.

## Sample Output

```
## Weekly Dev Summary

### Commits (24)
- feat: Add new authentication flow
- fix: Resolve memory leak in cache
- refactor: Improve API response times

### Closed Issues (5)
- #142 - Login redirect not working
- #156 - Dashboard loading slowly

### Merged PRs (8)
- #148 - Add dark mode support
- #151 - Update dependencies
```

## Customization

### Change Delivery Channel

Replace "Discord Notification" node with:
- **Slack**: Use Slack webhook
- **Email**: Use n8n email node with SMTP
- **Other**: Use appropriate HTTP request

### Adjust Schedule

Edit "Weekly Schedule" node:
- Change `triggerAtHour` and `triggerAtMinute`
- Modify `dayOfWeek` for different days

## Troubleshooting

**No data returned?**
- Check GitHub API rate limits
- Verify repository name format: `owner/repo`

**Claude API errors?**
- Verify API key is valid
- Check max_tokens setting

## License

MIT
