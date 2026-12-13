# ✦ OrigamiPop: imagined by a human, built by AI.
# Claude Code: add the OrigamiPop MCP server. Set ORIGAMIPOP_KEY first (POST https://api.origamipop.app/v1/keys/free).
claude mcp add --transport http origamipop https://api.origamipop.app/mcp --header "Authorization: Bearer $ORIGAMIPOP_KEY"
