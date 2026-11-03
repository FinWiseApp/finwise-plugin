# FinWise plugin

For Grok Build and Cursor. Connects your assistant to [FinWise](https://finwiseapp.io), a simple budget planner and net worth tracker that syncs your bank accounts.

Ask about your accounts and balances, what you spent and earned, how your budget is going, what bills are coming up, and how your net worth has changed. You can also make changes when you ask: recategorise transactions, add notes and tags, split a transaction, set budgets, and manage recurring bills.

The plugin can't move money or make payments. It only sees your own FinWise profile.

## Install in Grok Build

```bash
grok plugin install https://github.com/FinWiseApp/finwise-plugin
```

The first time it connects, your browser opens FinWise so you can sign in and choose what to allow. You need a FinWise account with an active trial or subscription.

## What this plugin contains

Only configuration: [`.mcp.json`](.mcp.json) and [`mcp.json`](mcp.json), a manifest for each tool, and a logo. There are no scripts, hooks or skills, and nothing runs on your machine.

- **Network endpoint:** `https://api.finwiseapp.io/mcp`, the FinWise MCP server, and its OAuth endpoints on the same host.
- **Credentials:** an OAuth token from the sign-in above, stored by your tool. No API key.
- **Data:** your FinWise accounts, transactions, budgets and net worth, sent to the assistant when a tool is called. See the [privacy policy](https://finwiseapp.io/privacy-policy).

## More

- [How the connection works](https://finwiseapp.io/mcp)
- Support: support@finwiseapp.io

## License

[MIT](LICENSE)
