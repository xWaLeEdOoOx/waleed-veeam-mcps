# waleed-veeam-mcps

**Language:** English | [العربية](README-AR.md)

One Docker image carrying **both** Veeam MCP servers:

- [waleed-vbr-mcp](https://github.com/xWaLeEdOoOx/waleed-vbr-mcp) — Veeam Backup & Replication (streamable HTTP on **:8801**)
- [waleed-vone-mcp](https://github.com/xWaLeEdOoOx/waleed-vone-mcp) — Veeam ONE monitoring/reporting (streamable HTTP on **:8802**)

Each server can be enabled or disabled independently via `VBR_MCP_ENABLED` /
`VONE_MCP_ENABLED`. Both serve Streamable HTTP at `/mcp` — register them in
MetaMCP (or any MCP client) as two HTTP endpoints from one container.

## Build & run

```bash
git clone https://github.com/xWaLeEdOoOx/waleed-veeam-mcps.git
cd waleed-veeam-mcps
cp .env.example .env    # fill in hosts + credentials
./build.sh              # pulls the two sibling repos, builds the image
docker compose up -d
```

`build.sh` expects the two repos as siblings (`../waleed-vbr-mcp`,
`../waleed-vone-mcp`) and clones them if missing (public clones only — for
private repos use a clone you already have, or a deploy token).

## MetaMCP registration

Point two upstreams at the same container:

- `http://<host>:8801/mcp` → VBR tools
- `http://<host>:8802/mcp` → Veeam ONE tools

## Security

The HTTP endpoints have **no authentication**. Publish 8801/8802 only on a
trusted network (e.g. Tailscale) or behind an authenticating reverse proxy.
Credentials live only in `.env` (gitignored).

## License

MIT