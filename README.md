# OnchainOS Skills 10 Guide / OnchainOS 十大 Skills 指南

A practical open-source handbook for the 10 official OKX OnchainOS skills.  
面向 OKX OnchainOS 官方 10 个技能的开源实战手册。

## Repository Scope / 仓库范围

This repository provides:  
本仓库提供：

- Skill-level overview: boundaries, use cases, and workflows  
  Skill 级别概览：边界、使用场景、工作流
- Command-level reference with precise CLI usage  
  命令级参考：精确 CLI 用法
- Raw `--help` snapshots for auditability  
  可审计的原始 `--help` 快照

## Included Files / 文件说明

- `ONCHAINOS_SKILLS_10_GUIDE.md`  
  Bilingual guide for all 10 skills, with workflows and command index.  
  10 个技能的中英双语总指南，含工作流与命令索引。

- `ONCHAINOS_COMMANDS_HELP_RAW.txt`  
  Raw CLI help dump from local machine.  
  本地导出的 CLI 原始帮助文本。

- `docs/ONCHAINOS_COMMANDS_HELP_RAW.txt`  
  Synced copy for docs directory.  
  `docs/` 目录下的同步副本。

- `scripts/dump_onchainos_help.sh`  
  Regeneration script for full help export.  
  一键重新导出完整帮助文本的脚本。

## Covered Skills / 覆盖技能

1. `okx-agentic-wallet`
2. `okx-audit-log`
3. `okx-dex-market`
4. `okx-dex-signal`
5. `okx-dex-swap`
6. `okx-dex-token`
7. `okx-dex-trenches`
8. `okx-onchain-gateway`
9. `okx-security`
10. `okx-wallet-portfolio`

## Baseline / 基线版本

- CLI version used: `onchainos 2.0.0`  
  使用的 CLI 版本：`onchainos 2.0.0`
- Data source: local `onchainos ... --help` outputs  
  数据来源：本机 `onchainos ... --help` 输出

## Quick Start / 快速开始

```bash
# Read guide / 阅读指南
cat ONCHAINOS_SKILLS_10_GUIDE.md

# Search commands / 搜索命令
rg "onchainos swap" ONCHAINOS_SKILLS_10_GUIDE.md

# Inspect raw help / 查看原始帮助
rg "onchainos wallet contract-call" ONCHAINOS_COMMANDS_HELP_RAW.txt
```

## Regenerate / 重新生成

```bash
bash scripts/dump_onchainos_help.sh
```

Then sync:  
然后同步：

```bash
cp docs/ONCHAINOS_COMMANDS_HELP_RAW.txt ONCHAINOS_COMMANDS_HELP_RAW.txt
```

## Notes / 备注

- `okx-audit-log` is a documentation-style skill and does not expose on-chain subcommands.  
  `okx-audit-log` 是文档型技能，不提供链上子命令。
- This repository is documentation-only.  
  本仓库仅提供文档，不直接执行交易。

## License / 许可证

MIT
