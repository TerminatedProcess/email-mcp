#!/usr/bin/env bash
# mryan: start email-mcp (stdio) behind supergateway as Streamable HTTP on 127.0.0.1:3110.
# Secrets come from the SOPS vault at start; nothing is written to disk.
set -euo pipefail
V=$HOME/.config/sops/vault.yaml
export EMAIL_MCP_KEY=$(sops -d --extract '["email-mcp-key"]' "$V")
TOKEN=$(sops -d --extract '["email-mcp-http-token"]' "$V")
exec node /home/dev/work/services/supergateway/dist/index.js \
  --stdio "node /home/dev/work/services/email-mcp/dist/index.js" \
  --outputTransport streamableHttp --host 127.0.0.1 --port 3110 --apiKey "$TOKEN"
