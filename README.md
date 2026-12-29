# StashGamma MCP servers

[StashGamma](https://www.stashgamma.com) runs two hosted [Model Context Protocol](https://modelcontextprotocol.io) servers over streamable HTTP. Nothing to install: point an MCP client at the URL.

| Server | URL | Auth |
|---|---|---|
| **EOD Stock Data** (`com.stashgamma/eod-stock-data`) | `https://www.stashgamma.com/api/dataapi/mcp` | Free API key |
| **QQQ Options Analyzer** (`com.stashgamma/options-analyzer`) | `https://www.stashgamma.com/api/options-analyzer/mcp` | None (per-IP fair-use limit) |

Both are listed in the [official MCP Registry](https://registry.modelcontextprotocol.io/v0/servers?search=stashgamma). This repository holds the listing metadata and client config examples only; the servers are hosted.

## EOD Stock Data

End-of-day OHLCV bars for U.S.-listed symbols, 15 years of history, as daily, weekly, monthly, quarterly or yearly candles. End-of-day only: nothing is real-time or intraday.

| Tool | What it does | Counts against quota |
|---|---|---|
| `get_eod_data` | OHLCV bars for a symbol over a date range; `interval` aggregates to weekly/monthly/quarterly/yearly; `adjusted=true` returns dividend-adjusted prices (raw, split-adjusted prices are the default) | 1 |
| `get_latest_quote` | Most recent daily bar plus the change vs the previous close | 1 |
| `get_api_usage` | Your plan, usage and remaining quota | free |
| `get_options_trade_menu` | QQQ expirations and strikes in the latest chain snapshot | free |
| `analyze_options_trade` | Payoff, breakevens and odds for a 1-4 leg QQQ options trade (see below) | 1 |
| `get_portfolio_positions`, `add_portfolio_position`, `import_portfolio_csv`, `remove_portfolio_position`, `clear_portfolio` | Read and manage the private position list of the account that owns the key | 1 each |

The free plan allows 300 requests per hour, 800 per day and 4,000 per week. REST and MCP calls on one key share the same quota.

**Get a free key** (no card): <https://www.stashgamma.com/profile?tab=developer>

`initialize` and `tools/list` answer without a key so a client or directory can read the tool list. Every tool call needs the key.

### Connect

Claude Code:

```bash
claude mcp add --transport http stashgamma-eod https://www.stashgamma.com/api/dataapi/mcp \
  --header "X-Api-Key: YOUR_API_KEY"
```

Cursor, VS Code and other clients: see [`examples/`](examples). For assistants whose connector form takes a single URL, the key can go in the path: `https://www.stashgamma.com/api/dataapi/mcp/YOUR_API_KEY`. Click-by-click guides for Claude and ChatGPT: <https://www.stashgamma.com/ai-integrations>.

Example prompts: "Get the last 60 daily bars for NVDA and tell me the highest close." / "Weekly candles for QQQ over the last year." / "Show my StashGamma portfolio positions."

## QQQ Options Analyzer (no key)

Enter a QQQ options trade (1-4 legs, one expiration) and get its payoff at expiration with breakevens and max profit/loss, the market-implied probability of profit from chain IV, and a 20-year empirical distribution for the same horizon. Two tools: `get_options_trade_menu` (free, call first) and `analyze_options_trade`.

```bash
claude mcp add --transport http stashgamma-options https://www.stashgamma.com/api/options-analyzer/mcp
```

Page with details and more client snippets: <https://www.stashgamma.com/options-analyzer-mcp>

## Notes

- All tools are read-only except the portfolio write tools, which only ever touch the account that owns the key.
- Prices are current-basis (split-adjusted at source). History is overwritten nightly; there is no point-in-time or revision history.
- StashGamma is for educational purposes. Nothing here is investment advice.

[Terms](https://www.stashgamma.com/terms) · [Privacy](https://www.stashgamma.com/privacy) · [Developer docs](https://www.stashgamma.com/developer-docs#mcp)
