# OnchainOS 10 Skills Guide / OnchainOS 10 个技能使用指南

> Baseline / 基线：`onchainos 2.0.0` local CLI help output / 本机 CLI `--help` 输出

## 1. Skill Overview / 技能概览

| Skill | Module | EN Purpose | 中文用途 |
|---|---|---|---|
| `okx-agentic-wallet` | `wallet` | Auth, accounts, balances, transfers, contract calls | 登录、账户、余额、转账、合约调用 |
| `okx-audit-log` | audit docs | Audit log path/format guidance | 审计日志路径与格式说明 |
| `okx-dex-market` | `market` | Price, K-line, wallet PnL | 价格、K线、地址盈亏 |
| `okx-dex-signal` | `signal` | Smart money/KOL/whale signals | 大户/KOL/聪明钱信号 |
| `okx-dex-swap` | `swap` | Quote/approve/swap flow | 报价、授权、兑换流程 |
| `okx-dex-token` | `token` | Token discovery and analytics | 代币发现与数据分析 |
| `okx-dex-trenches` | `memepump` | Meme/pump scanning and dev analysis | Meme 新币扫描与开发者分析 |
| `okx-onchain-gateway` | `gateway` | Gas/simulate/broadcast/orders | Gas、模拟、广播、订单追踪 |
| `okx-security` | `security` | Token/tx/signature/dapp risk scan | 代币/交易/签名/DApp 风险扫描 |
| `okx-wallet-portfolio` | `portfolio` | Address-level portfolio/balances | 地址资产总览与余额 |

## 2. Auth / 登录与鉴权

### 2.1 Email OTP / 邮箱验证码登录

```bash
onchainos wallet login <email> --locale zh-CN
onchainos wallet verify <otp>
```

### 2.2 AK Login (API Key) / AK 登录（API Key）

Required env vars / 需要同时配置：

- `OKX_API_KEY`
- `OKX_SECRET_KEY`
- `OKX_PASSPHRASE`

```bash
export OKX_API_KEY="..."
export OKX_SECRET_KEY="..."
export OKX_PASSPHRASE="..."
onchainos wallet login --force
```

## 3. Practical Usage by Skill / 按技能的实践用法

### 3.1 `okx-agentic-wallet`
- EN: wallet auth, addresses, balance, send, contract-call, history.
- 中文：钱包登录、地址、余额、转账、合约调用、历史。
- Common flow / 常用流程：
1. `onchainos wallet login` + `onchainos wallet verify`
2. `onchainos wallet addresses`
3. `onchainos wallet balance`
4. `onchainos wallet send`
5. `onchainos wallet contract-call`

### 3.2 `okx-audit-log`
- EN: provides audit log location/format, no on-chain execution.
- 中文：仅提供审计日志路径和格式，不执行链上命令。
- Path / 路径：`~/.onchainos/audit.jsonl` (or `$ONCHAINOS_HOME/audit.jsonl`)

### 3.3 `okx-dex-market`
- EN: token prices, K-lines, and portfolio PnL.
- 中文：代币价格、K线和钱包盈亏。
- Common flow / 常用流程：`market price` -> `market kline` -> `market portfolio-overview`

### 3.4 `okx-dex-signal`
- EN: smart money/KOL/whale buy-side signals.
- 中文：聪明钱/KOL/巨鲸买入信号。
- Common flow / 常用流程：`signal chains` -> `signal list --chain <chain>`

### 3.5 `okx-dex-swap`
- EN: quote + approve + swap tx building.
- 中文：报价 + 授权 + 兑换交易数据生成。
- Common flow / 常用流程：`swap quote` -> `swap approve` (if needed) -> `swap swap` -> `wallet contract-call`

### 3.6 `okx-dex-token`
- EN: search/info/holders/liquidity/trades.
- 中文：搜索、信息、持仓分布、流动性、交易流。
- Common flow / 常用流程：`token search` -> `token info` -> `token advanced-info` + `token holders`

### 3.7 `okx-dex-trenches`
- EN: meme launch scans + developer intelligence.
- 中文：Meme 新盘扫描 + 开发者分析。
- Common flow / 常用流程：`memepump tokens` -> `token-details` -> `token-dev-info`/`token-bundle-info`/`aped-wallet`

### 3.8 `okx-onchain-gateway`
- EN: gas, simulation, broadcasting, status tracking.
- 中文：Gas、模拟、广播、状态追踪。
- Common flow / 常用流程：`gateway gas` -> `gateway simulate` -> `gateway broadcast` -> `gateway orders`

### 3.9 `okx-security`
- EN: security checks before buy/click/sign.
- 中文：买币前、点链接前、签名前的安全检查。
- Common flow / 常用流程：`security token-scan` / `security dapp-scan` / `security sig-scan`

### 3.10 `okx-wallet-portfolio`
- EN: address-level valuation and balance views.
- 中文：地址级总资产与余额视图。
- Common flow / 常用流程：`portfolio chains` -> `portfolio total-value` -> `portfolio all-balances`

## 4. Full Command Catalog (60) / 全量命令清单（60 条）
| Command | Description | Usage |
|---|---|---|
| `onchainos wallet login` | Start login flow — sends OTP to email, or AK login if no email provided | `onchainos wallet login [OPTIONS] [EMAIL]` |
| `onchainos wallet verify` | Verify OTP code from email | `onchainos wallet verify [OPTIONS] <OTP>` |
| `onchainos wallet add` | Add a new wallet account | `onchainos wallet add [OPTIONS]` |
| `onchainos wallet switch` | Switch active account | `onchainos wallet switch [OPTIONS] <ACCOUNT_ID>` |
| `onchainos wallet status` | Show current wallet status | `onchainos wallet status [OPTIONS]` |
| `onchainos wallet addresses` | Show wallet addresses grouped by chain category (XLayer, EVM, Solana) | `onchainos wallet addresses [OPTIONS]` |
| `onchainos wallet logout` | Logout and clear all stored credentials | `onchainos wallet logout [OPTIONS]` |
| `onchainos wallet chains` | List all supported chains (cached locally, refreshes every 10 minutes) | `onchainos wallet chains [OPTIONS]` |
| `onchainos wallet balance` | Query wallet balances | `onchainos wallet balance [OPTIONS]` |
| `onchainos wallet send` | Send a transaction (native or token transfer) | `onchainos wallet send [OPTIONS] --amount <AMOUNT> --receipt <RECEIPT> --chain <CHAIN>` |
| `onchainos wallet history` | Query transaction history or detail | `onchainos wallet history [OPTIONS]` |
| `onchainos wallet contract-call` | Call a smart contract (EVM inputData or SOL unsigned tx) | `onchainos wallet contract-call [OPTIONS] --to <TO> --chain <CHAIN>` |
| `onchainos market price` | Get token price (by contract address) | `onchainos market price [OPTIONS] --address <ADDRESS>` |
| `onchainos market prices` | Get prices for multiple tokens (POST, batch query) | `onchainos market prices [OPTIONS] --tokens <TOKENS>` |
| `onchainos market kline` | Get K-line / candlestick data | `onchainos market kline [OPTIONS] --address <ADDRESS>` |
| `onchainos market index` | Get index price (aggregated from multiple sources) | `onchainos market index [OPTIONS] --address <ADDRESS>` |
| `onchainos market portfolio-supported-chains` | Get supported chains for portfolio PnL endpoints | `onchainos market portfolio-supported-chains [OPTIONS]` |
| `onchainos market portfolio-overview` | Get wallet portfolio overview: realized/unrealized PnL, win rate, trading stats | `onchainos market portfolio-overview [OPTIONS] --address <ADDRESS> --chain <CHAIN>` |
| `onchainos market portfolio-dex-history` | Get wallet DEX transaction history (paginated) | `onchainos market portfolio-dex-history [OPTIONS] --address <ADDRESS> --chain <CHAIN> --begin <BEGIN> --end <END>` |
| `onchainos market portfolio-recent-pnl` | Get recent token PnL records for a wallet (paginated) | `onchainos market portfolio-recent-pnl [OPTIONS] --address <ADDRESS> --chain <CHAIN>` |
| `onchainos market portfolio-token-pnl` | Get latest PnL snapshot for a specific token in a wallet | `onchainos market portfolio-token-pnl [OPTIONS] --address <ADDRESS> --chain <CHAIN> --token <TOKEN>` |
| `onchainos signal chains` | Get supported chains for market signals | `onchainos signal chains [OPTIONS]` |
| `onchainos signal list` | Get latest signal list (smart money / KOL / whale activity) | `onchainos signal list [OPTIONS] --chain <CHAIN>` |
| `onchainos swap quote` | Get swap quote (read-only price estimate) | `onchainos swap quote [OPTIONS] --from <FROM> --to <TO> --amount <AMOUNT> --chain <CHAIN>` |
| `onchainos swap swap` | Get swap transaction data (quote → sign → broadcast) | `onchainos swap swap [OPTIONS] --from <FROM> --to <TO> --amount <AMOUNT> --chain <CHAIN> --wallet <WALLET>` |
| `onchainos swap approve` | Get ERC-20 approval transaction data | `onchainos swap approve [OPTIONS] --token <TOKEN> --amount <AMOUNT> --chain <CHAIN>` |
| `onchainos swap chains` | Get supported chains for DEX aggregator | `onchainos swap chains [OPTIONS]` |
| `onchainos swap liquidity` | Get available liquidity sources on a chain | `onchainos swap liquidity [OPTIONS] --chain <CHAIN>` |
| `onchainos token search` | Search for tokens by name, symbol, or address | `onchainos token search [OPTIONS] --query <QUERY>` |
| `onchainos token info` | Get token basic info (name, symbol, decimals, logo) | `onchainos token info [OPTIONS] --address <ADDRESS>` |
| `onchainos token holders` | Get token holder distribution (top 100) | `onchainos token holders [OPTIONS] --address <ADDRESS>` |
| `onchainos token trending` | Get trending / top tokens | `onchainos token trending [OPTIONS]` |
| `onchainos token price-info` | Get detailed price info (price, market cap, liquidity, volume, 24h change) | `onchainos token price-info [OPTIONS] --address <ADDRESS>` |
| `onchainos token liquidity` | Get top 5 liquidity pools for a token | `onchainos token liquidity [OPTIONS] --address <ADDRESS>` |
| `onchainos token hot-tokens` | Get hot token list ranked by trending score or X mentions (max 100 results) | `onchainos token hot-tokens [OPTIONS]` |
| `onchainos token advanced-info` | Get advanced token info (risk, creator, dev stats, holder concentration) | `onchainos token advanced-info [OPTIONS] --address <ADDRESS>` |
| `onchainos token top-trader` | Get top traders (profit addresses) for a token | `onchainos token top-trader [OPTIONS] --address <ADDRESS>` |
| `onchainos token trades` | Get token trade history on DEX, with optional tag and wallet filters | `onchainos token trades [OPTIONS] --address <ADDRESS>` |
| `onchainos memepump chains` | Get supported chains and protocols for Meme Pump | `onchainos memepump chains [OPTIONS]` |
| `onchainos memepump tokens` | Get Meme Pump token list (filtered) | `onchainos memepump tokens [OPTIONS] --chain <CHAIN>` |
| `onchainos memepump token-details` | Get Meme Pump token details | `onchainos memepump token-details [OPTIONS] --address <ADDRESS>` |
| `onchainos memepump token-dev-info` | Get Meme Pump token developer info | `onchainos memepump token-dev-info [OPTIONS] --address <ADDRESS>` |
| `onchainos memepump similar-tokens` | Get similar tokens for a Meme Pump token | `onchainos memepump similar-tokens [OPTIONS] --address <ADDRESS>` |
| `onchainos memepump token-bundle-info` | Get Meme Pump token bundle (bundler/sniper) info | `onchainos memepump token-bundle-info [OPTIONS] --address <ADDRESS>` |
| `onchainos memepump aped-wallet` | Get Meme Pump aped (co-invested) wallet data | `onchainos memepump aped-wallet [OPTIONS] --address <ADDRESS>` |
| `onchainos gateway gas` | Get current gas prices for a chain | `onchainos gateway gas [OPTIONS] --chain <CHAIN>` |
| `onchainos gateway gas-limit` | Estimate gas limit for a transaction | `onchainos gateway gas-limit [OPTIONS] --from <FROM> --to <TO> --chain <CHAIN>` |
| `onchainos gateway simulate` | Simulate a transaction (dry-run) | `onchainos gateway simulate [OPTIONS] --from <FROM> --to <TO> --data <DATA> --chain <CHAIN>` |
| `onchainos gateway broadcast` | Broadcast a signed transaction | `onchainos gateway broadcast [OPTIONS] --signed-tx <SIGNED_TX> --address <ADDRESS> --chain <CHAIN>` |
| `onchainos gateway orders` | Track broadcast order status | `onchainos gateway orders [OPTIONS] --address <ADDRESS> --chain <CHAIN>` |
| `onchainos gateway chains` | Get supported chains for gateway | `onchainos gateway chains [OPTIONS]` |
| `onchainos security token-scan` | Batch token security scan — detect honeypots, high tax, mint risks. Three input modes: 1. --tokens "chainId:addr,..."   — explicit token list (up to 50) 2. --address <wallet_addr>       — scan all tokens held at a wallet address 3. (no flags)                    — scan tokens of the logged-in agentic wallet | `onchainos security token-scan [OPTIONS]` |
| `onchainos security dapp-scan` | DApp / URL security scan — detect phishing sites, blacklisted domains | `onchainos security dapp-scan [OPTIONS] --domain <DOMAIN>` |
| `onchainos security tx-scan` | Transaction pre-execution security scan (EVM & Solana) | `onchainos security tx-scan [OPTIONS] --from <FROM> --chain <CHAIN>` |
| `onchainos security approvals` | Query token approval / permit2 authorizations | `onchainos security approvals [OPTIONS] --address <ADDRESS>` |
| `onchainos security sig-scan` | Message signature security scan — detect phishing signatures (EIP-712, personal_sign) | `onchainos security sig-scan [OPTIONS] --from <FROM> --chain <CHAIN> --sig-method <SIG_METHOD> --message <MESSAGE>` |
| `onchainos portfolio chains` | Get supported chains for balance queries | `onchainos portfolio chains [OPTIONS]` |
| `onchainos portfolio total-value` | Get total asset value for a wallet address | `onchainos portfolio total-value [OPTIONS] --address <ADDRESS> --chains <CHAINS>` |
| `onchainos portfolio all-balances` | Get all token balances for a wallet address | `onchainos portfolio all-balances [OPTIONS] --address <ADDRESS> --chains <CHAINS>` |
| `onchainos portfolio token-balances` | Get specific token balances for a wallet address | `onchainos portfolio token-balances [OPTIONS] --address <ADDRESS> --tokens <TOKENS>` |
