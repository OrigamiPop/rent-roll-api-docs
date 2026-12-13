<!-- ✦ OrigamiPop: imagined by a human, built by AI. -->
# OrigamiPop Rent Roll & T-12 API

Rent roll, unit mix and T-12 to JSON, checked against the printed totals. $1 a document.

Send a rent roll or T-12 operating statement (PDF, including scans, CSV, XLSX or XLSM, up to 10 MB). Get back units,
unit-type rows and T-12 lines as JSON, CSV or XLSX. Every field is marked `extracted`, `missing` or `flagged`, and a
`verification` block says which of the document's own printed totals matched.

**This repo holds the public docs: the OpenAPI spec, examples and MCP configs. The API is a hosted service and is
closed source.** Full docs: https://origamipop.app/api/ · Reference: https://origamipop.app/api/reference/

## Try it: 5 free reads, no sign-up, no card

```bash
curl -X POST https://api.origamipop.app/v1/keys/free
```

The reply has `api_key` (shown once; we keep only its hash). Then:

```bash
export ORIGAMIPOP_KEY=op_live_...
curl -X POST "https://api.origamipop.app/v1/reads?wait=50" \
  -H "Authorization: Bearer $ORIGAMIPOP_KEY" -F "file=@samples/sample-rent-roll.pdf"
```

`?wait=50` returns the finished read in one call, or `202` with the read id if it's still running
(`GET /v1/reads/{id}`). Add `?format=csv` or `?format=xlsx` to that GET for a file.

## What's here

| Path | What |
|---|---|
| [`openapi.yaml`](openapi.yaml) | The REST contract (OpenAPI 3.1), copied from https://api.origamipop.app/openapi.yaml |
| [`examples/quickstart.sh`](examples/quickstart.sh) | Free key, read, poll, print (curl + jq) |
| [`examples/read_rent_roll.py`](examples/read_rent_roll.py) | Python: read a rent roll, print units, flags and checks |
| [`examples/read_t12.mjs`](examples/read_t12.mjs) | Node: read a T-12, print the summary |
| [`examples/cross_check.sh`](examples/cross_check.sh) | Rent roll vs T-12 cross-check (free) |
| [`mcp/`](mcp/) | MCP configs for Claude Code, VS Code, Cursor and any JSON-config client |
| [`samples/`](samples/) | Two fictional sample documents to test with |
| [Postman collection](https://www.postman.com/origamipop-api/origamipop-rent-roll-t-12-api/overview) | Every endpoint, ready to fork; set `bearerToken` to your key |

## MCP

Endpoint: `https://api.origamipop.app/mcp` (Streamable HTTP). Tools: `read_rent_roll`, `get_read`, `cross_check`,
`get_account`. Without a key the server answers `initialize`, `tools/list` and `ping`, so you can see the tools
first; calling a tool needs a key. Listed in the official MCP registry as `app.origamipop/rent-roll-api`.

```bash
claude mcp add --transport http origamipop https://api.origamipop.app/mcp --header "Authorization: Bearer $ORIGAMIPOP_KEY"
```

Don't put your key in a config file you share or commit.

## Pricing

5 free reads per key. Packs from $25 for 25 reads, or $79 a month for 300 reads. Details:
https://origamipop.app/api/#pricing

## Data

OrigamiPop never stores your files. Results are deleted after 1 hour. Tenant names are off by default
(`include_tenant_names=true` turns them on, for commercial rent rolls). Documents are read through Anthropic's API,
which deletes API data within 30 days.
Privacy policy: https://origamipop.app/privacy/

## Support

hello@origamipop.app. Issues in this repo are welcome for docs and example problems.

The examples and configs here are MIT licensed (see [LICENSE](LICENSE)). The API itself is not open source.
