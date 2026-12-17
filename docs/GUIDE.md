# Metaos 引导与使用手册

> L2 编排引擎：决策门控、免疫（immunity）与路由。

## 这是什么

Metaos 在服务与工具之间做**编排决策**：哪些调用被允许、按什么策略路由、
异常时如何免疫（降级/隔离），并把决策过程留痕。

## 安装

```bash
uv sync
```

## 快速开始

```bash
uv run metaos --help
uv run metaos-agent --help
```

## 命令参考

| 入口 | 用途 |
|---|---|
| `metaos` | 主编排 CLI（决策门控 / 路由） |
| `metaos-agent` | Agent 侧入口 |

## 示例

- [`../examples/metaos_demo.sh`](../examples/metaos_demo.sh)

## 常见任务

| 想做 | 做法 |
|---|---|
| 看可用命令 | `uv run metaos --help` |
| 作为库使用 | `from metaos... import ...`（见 `src/metaos/`） |

## 延伸阅读

- [README.md](../README.md) · [ARCHITECTURE.md](../ARCHITECTURE.md)
