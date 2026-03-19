# OnchainOS Skills 10 Guide

A practical, open-source handbook for the **10 official OKX OnchainOS skills**.

This repository provides:

- A skill-level overview (boundaries, use cases, workflow)
- A command-level reference (precise CLI usages)
- A raw `--help` snapshot generated from local CLI for auditability

## What is Included

- `ONCHAINOS_SKILLS_10_GUIDE.md`
  - Human-friendly guide for all 10 skills
  - Skill responsibilities, common workflows, and command index
- `ONCHAINOS_COMMANDS_HELP_RAW.txt`
  - Raw output of `onchainos <module> <command> --help`
  - Useful for exact flags/arguments verification

## Covered Skills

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

## Source Baseline

- CLI version used for extraction: **onchainos 2.0.0**
- Extraction method: local `--help` command dumps from each module/subcommand

## Quick Start

```bash
# read guide
cat ONCHAINOS_SKILLS_10_GUIDE.md

# search a command
rg "onchainos swap" ONCHAINOS_SKILLS_10_GUIDE.md

# inspect raw help
rg "onchainos wallet contract-call" ONCHAINOS_COMMANDS_HELP_RAW.txt
```

## Regenerate (Optional)

If your local `onchainos` version changes, re-export help and refresh docs:

```bash
# 1) export all help outputs
bash scripts/dump_onchainos_help.sh

# 2) review output under docs/
```

## Notes

- `okx-audit-log` is a documentation-style skill and does not expose on-chain CLI subcommands.
- This repo is documentation-only; it does not execute trades or transactions.

## License

MIT
