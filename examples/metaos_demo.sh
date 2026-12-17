#!/usr/bin/env bash
# Metaos 入口演示。
# 运行：cd omostation-metaos && uv run bash examples/metaos_demo.sh
set -euo pipefail
echo "== metaos CLI =="
uv run metaos --help || true
echo
echo "== metaos-agent CLI =="
uv run metaos-agent --help || true
