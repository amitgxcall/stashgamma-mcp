# Claude Code: StashGamma EOD data + QQQ options analyzer + portfolio (free API key)
claude mcp add --transport http stashgamma-eod https://www.stashgamma.com/api/dataapi/mcp \
  --header "X-Api-Key: YOUR_API_KEY"

# Claude Code: key-free QQQ options analyzer only
claude mcp add --transport http stashgamma-options https://www.stashgamma.com/api/options-analyzer/mcp
