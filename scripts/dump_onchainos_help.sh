#!/usr/bin/env bash
set -euo pipefail

# EN: Export all module/subcommand help into docs file.
# 中文：导出所有模块/子命令帮助到 docs 文件。
OUT="docs/ONCHAINOS_COMMANDS_HELP_RAW.txt"
: > "$OUT"

for m in wallet market signal swap token memepump gateway security portfolio; do
  echo "\n## onchainos $m --help" >> "$OUT"
  onchainos "$m" --help >> "$OUT"

  case "$m" in
    wallet) subs=(login verify add switch status addresses logout chains balance send history contract-call) ;;
    market) subs=(price prices kline index portfolio-supported-chains portfolio-overview portfolio-dex-history portfolio-recent-pnl portfolio-token-pnl) ;;
    signal) subs=(chains list) ;;
    swap) subs=(quote swap approve chains liquidity) ;;
    token) subs=(search info holders trending price-info liquidity hot-tokens advanced-info top-trader trades) ;;
    memepump) subs=(chains tokens token-details token-dev-info similar-tokens token-bundle-info aped-wallet) ;;
    gateway) subs=(gas gas-limit simulate broadcast orders chains) ;;
    security) subs=(token-scan dapp-scan tx-scan approvals sig-scan) ;;
    portfolio) subs=(chains total-value all-balances token-balances) ;;
  esac

  for s in "${subs[@]}"; do
    echo "\n### onchainos $m $s --help" >> "$OUT"
    onchainos "$m" "$s" --help >> "$OUT"
  done
done

echo "Wrote: $OUT"
