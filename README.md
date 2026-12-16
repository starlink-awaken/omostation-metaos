---
type: derived
source: projects/metaos
owner: governance-team
last_updated: 2026-09-03
last-reviewed: 2026-09-18

---

# MetaOS

🌐 [简体中文](README.zh.md)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Contributing](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Security](https://img.shields.io/badge/security-policy-blue.svg)](SECURITY.md)
[![Python](https://img.shields.io/badge/python-3.13+-blue.svg)](https://www.python.org/)
[![uv](https://img.shields.io/badge/uv-package%20manager-purple.svg)](https://docs.astral.sh/uv/)

> 独立项目 · 从 omostation kairon monorepo 拆出 (P30-W1-METAOS-EXTRACT, 2026-06-06)
> 架构归属: L2 编排引擎 (见 `.omo/_knowledge/management/architecture-final-state-v3.md`)

决策门控、免疫监控、路由、数字资产引擎。

## 职责

- 决策门控 (decision gate)
- 免疫监控 (immune)
- 路由 (router)
- 层管理 (m_layer / d_layer / governance / community)
- MCP stdio 服务 (多 session 隔离)
- 死锁检测 (deadlock detector)
- 仪表盘 (dashboard)

## 快速开始

```bash
uv sync
uv run python -c "import metaos; print(metaos.__version__)"
uv run pytest tests/ -v
```

## CLI

```bash
metaos --help                  # 查看所有命令
metaos status                  # 体系健康度
metaos trace                   # 最近决策日志
metaos gate <decision_desc>    # 决策门控
metaos review <action> <exp> <act>  # 微粒复盘
metaos ssot-scan               # SSOT 覆盖扫描
```

## MCP

```bash
metaos-mcp                     # 启动 MCP stdio 服务 (JSON-RPC)
```

多 session 隔离版，每个 MCP 连接使用独立 H + token。

## 依赖关系

- **被依赖**: `cockpit` (L3 入口)、`agora` (I0 路由，可选)
- **依赖**:
  - 外部: `fastmcp`, `structlog`, `pyyaml`, `requests`
  - Workspace 内: `agora` (A2A/MCP bootstrap), `bus-foundation` (事件总线), `l4-kernel` (L4 域/KEMS 卡片面)

> 注：虽然核心引擎可独立运行，但完整功能依赖上述 workspace 内项目，具体见 `pyproject.toml`。

## 迁移历史

- **2026-06-06** 从 `projects/kairon/packages/metaos` 拆出 (P30-W1 METAOS-EXTRACT)
  - 源码行数/模块数以实际文件为准 (`find src -name "*.py" | wc -l`)
  - 测试行数以实际文件为准 (`find tests -name "*.py" | wc -l`)
  - git 历史: 通过 `git mv` 至 kairon `_staging` 中转, 然后物理迁出 (保留 rename 检测)
  - 7.1.0 → 0.1.0 (独立项目, 重新计版本)

## 包结构

```
metaos/
├── pyproject.toml
├── README.md
├── src/metaos/
│   ├── __init__.py
│   ├── metaos.py            # 核心
│   ├── metaos_main.py       # 主入口
│   ├── mcp_server.py        # MCP stdio
│   ├── l2_controller.py     # L2 控制器
│   ├── deadlock_detector.py # 死锁检测
│   ├── dashboard.py         # 仪表盘
│   ├── onboard.py           # 引导
│   ├── run.py               # 运行
│   ├── cli/                 # CLI 实现
│   ├── core/                # 核心 (engine/gate/immune/router/types)
│   ├── layers/              # 层 (m/d/governance/community)
│   ├── scenarios/           # 场景测试
│   └── config/              # 配置
└── tests/
    ├── test_deadlock_detector.py
    ├── test_l2_controller.py
    └── test_unit.py
```
## Project Governance

- [Maintainers](MAINTAINERS.md)
- [Acknowledgments](ACKNOWLEDGMENTS.md)

- [Development](docs/DEVELOPMENT.md)
- [Release Process](RELEASE.md)

- [Governance](GOVERNANCE.md)
- [Support](SUPPORT.md)

- [Contributing](CONTRIBUTING.md)
- [Security Policy](SECURITY.md)
- [Changelog](CHANGELOG.md)
- [License](LICENSE)
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Contributors](CONTRIBUTORS.md)
## Documentation

- Developer guide: [`AGENTS.md`](AGENTS.md)
- AI context loader: [`CLAUDE.md`](CLAUDE.md) when present
- Workspace architecture: [`https://github.com/starlink-awaken/omostation/blob/main/ARCHITECTURE.md`](https://github.com/starlink-awaken/omostation/blob/main/ARCHITECTURE.md)
- Layer placement: [`https://github.com/starlink-awaken/omostation/blob/main/LAYER-INDEX.md`](https://github.com/starlink-awaken/omostation/blob/main/LAYER-INDEX.md)
- System index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/SYSTEM-INDEX.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/SYSTEM-INDEX.md) — 统一导航入口
- Projects index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-PROJECTS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-PROJECTS.md) — 项目索引
- Tools index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-TOOLS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-TOOLS.md) — 工具索引
- Knowledge index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-KNOWLEDGE.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-KNOWLEDGE.md) — 知识索引
- Agents index: [`https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-AGENTS.md`](https://github.com/starlink-awaken/omostation/blob/main/docs/INDEX-AGENTS.md) — Agent索引

## Getting Help

- [FAQ](docs/FAQ.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)
- [API / Usage Reference](docs/API.md)
- [Architecture Overview](docs/ARCHITECTURE.md)

## Installation

```bash
# Clone the workspace recursively
git clone --recursive https://github.com/starlink-awaken/omostation.git
cd omostation/projects/metaos

# Install dependencies with uv
uv sync
```

Requires Python 3.13+ (see `pyproject.toml`).
---

## 项目状态 (动态数据)

| 指标 | 权威读源 | 说明 |
|------|----------|------|
| 版本 | `pyproject.toml` → `[project.version]` | 以 pyproject.toml 为准 |
| 测试数 | `pytest --collect-only -q` | 动态计数 |
| 代码行数 | `find src -name "*.py" \| wc -l` | 以实际文件为准 |
| 源文件数 | `find src -name "*.py" \| wc -l` | 以实际文件为准 |
| 测试文件数 | `find tests -name "*.py" \| wc -l` | 以实际文件为准 |

> **doc-ssot 契约**: 上表中的所有数字均为易变事实, 不在本文件硬编码. 运行权威读源命令获取实时值.
> 模板: `.omo/standards/readme-template.md` | 检测: `bin/gac/check-readme-hardcoded.py`

