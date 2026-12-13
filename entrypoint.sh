#!/usr/bin/env bash
# Starts the enabled Veeam MCP servers (streamable HTTP) inside one container.
set -euo pipefail

pids=()

cleanup() {
    for pid in "${pids[@]:-}"; do
        kill "$pid" 2>/dev/null || true
    done
    wait
}
trap cleanup TERM INT

if [ "${VBR_MCP_ENABLED:-true}" = "true" ]; then
    echo "[entrypoint] starting veeam-mcp (VBR) on :${VBR_MCP_PORT:-8801}"
    MCP_TRANSPORT=http MCP_HOST=0.0.0.0 MCP_PORT="${VBR_MCP_PORT:-8801}" \
        veeam-mcp &
    pids+=($!)
fi

if [ "${VONE_MCP_ENABLED:-true}" = "true" ]; then
    echo "[entrypoint] starting vone-mcp (Veeam ONE) on :${VONE_MCP_PORT:-8802}"
    MCP_TRANSPORT=http MCP_HOST=0.0.0.0 MCP_PORT="${VONE_MCP_PORT:-8802}" \
        vone-mcp &
    pids+=($!)
fi

if [ "${#pids[@]}" -eq 0 ]; then
    echo "[entrypoint] both servers disabled (VBR_MCP_ENABLED/VONE_MCP_ENABLED) - nothing to do" >&2
    exit 1
fi

# Exit as soon as any server dies, so the container restarts cleanly.
wait -n