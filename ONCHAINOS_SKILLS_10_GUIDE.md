# OnchainOS 10 Skills 功能与使用说明（精确到每个命令）

> 生成基准：`onchainos 2.0.0`（本机 `--help` 实测）  
> 覆盖范围：10 个 OKX skills

## 1. Skills 总览

| Skill | 对应模块 | 核心用途 |
|---|---|---|
| `okx-agentic-wallet` | `wallet` | 登录、账户、余额、转账、合约调用、历史 |
| `okx-audit-log` | 日志文件规范 | 导出/定位审计日志，不做链上操作 |
| `okx-dex-market` | `market` | 价格、K线、钱包 PnL |
| `okx-dex-signal` | `signal` | Smart Money/KOL/Whale 信号 |
| `okx-dex-swap` | `swap` | 报价、授权、换币交易数据 |
| `okx-dex-token` | `token` | 代币搜索、详情、持仓分布、交易流 |
| `okx-dex-trenches` | `memepump` | Meme/Pump 新币扫描与开发者分析 |
| `okx-onchain-gateway` | `gateway` | Gas、模拟、广播、订单追踪 |
| `okx-security` | `security` | 代币/交易/签名/DApp 安全扫描 |
| `okx-wallet-portfolio` | `portfolio` | 指定地址资产总览与余额 |

---

## 2. 登录与鉴权

### 2.1 邮箱 OTP 登录（常用）

```bash
onchainos wallet login 你的邮箱 --locale zh-CN
onchainos wallet verify 6位验证码
```

### 2.2 AK（API Key）登录（高频推荐）

需要同时配置 3 个环境变量：

- `OKX_API_KEY`
- `OKX_SECRET_KEY`
- `OKX_PASSPHRASE`

```bash
export OKX_API_KEY="..."
export OKX_SECRET_KEY="..."
export OKX_PASSPHRASE="..."
onchainos wallet login --force
```

---

## 3. 每个 Skill 的功能与使用说明

## 3.1 `okx-agentic-wallet`

### 负责什么
- 钱包登录、账户切换、地址查询
- 余额查询、转账、合约调用
- 交易历史查询

### 常用流程
1. 登录：`wallet login` + `wallet verify`
2. 看地址：`wallet addresses`
3. 看余额：`wallet balance`
4. 转账：`wallet send`
5. 合约交互：`wallet contract-call`

### 示例
```bash
onchainos wallet status
onchainos wallet balance
onchainos wallet send --amount 0.01 --receipt 0xabc... --chain 196
```

## 3.2 `okx-audit-log`

### 负责什么
- 仅提供审计日志路径和格式说明
- 不执行链上命令

### 关键说明
- 日志路径：`~/.onchainos/audit.jsonl`
- 若设置了 `ONCHAINOS_HOME`：`$ONCHAINOS_HOME/audit.jsonl`
- 格式：JSON Lines（每行一条）
- 轮转：最多 10000 行，保留设备头 + 最近 5000 条

## 3.3 `okx-dex-market`

### 负责什么
- 单币/批量价格
- K 线
- 钱包 PnL 概览与历史

### 常用流程
1. 先看价格：`market price`
2. 再看趋势：`market kline`
3. 地址盈亏：`market portfolio-overview`

## 3.4 `okx-dex-signal`

### 负责什么
- 追踪 smart money / KOL / whale 买入信号

### 常用流程
1. 查支持链：`signal chains`
2. 拉最新信号：`signal list --chain ...`

## 3.5 `okx-dex-swap`

### 负责什么
- 获取 swap 报价
- 生成 approve 数据
- 生成 swap 交易数据（再配合 `wallet contract-call` 广播）

### 常用流程（EVM）
1. `swap quote`
2. （非原生币卖出时）`swap approve`
3. `swap swap`
4. `wallet contract-call`

## 3.6 `okx-dex-token`

### 负责什么
- 搜索 token
- 查 token 基础信息/高级信息/交易流/持仓结构

### 常用流程
1. 搜索：`token search`
2. 基础信息：`token info`
3. 风险与结构：`token advanced-info` + `token holders`

## 3.7 `okx-dex-trenches`

### 负责什么
- Meme/Pump 新币扫描
- 开发者背景、bundler/sniper、同车钱包

### 常用流程
1. 查支持链：`memepump chains`
2. 扫新币：`memepump tokens --stage NEW`
3. 深入分析：`token-dev-info` / `token-bundle-info` / `aped-wallet`

## 3.8 `okx-onchain-gateway`

### 负责什么
- Gas 查询、gas limit 估算
- 交易模拟
- 广播签名交易
- 订单跟踪

### 常用流程
1. `gateway gas`
2. `gateway simulate`
3. `gateway broadcast`
4. `gateway orders`

## 3.9 `okx-security`

### 负责什么
- 代币风险扫描（honeypot 等）
- DApp 域名安全
- 交易预执行安全
- 授权检查
- 签名安全

### 常用流程
1. 买币前：`security token-scan`
2. 点链接前：`security dapp-scan`
3. 签名前：`security sig-scan`

## 3.10 `okx-wallet-portfolio`

### 负责什么
- 指定地址资产总值
- 全量 token 余额
- 指定 token 余额

### 常用流程
1. 查链：`portfolio chains`
2. 查总资产：`portfolio total-value`
3. 查全量余额：`portfolio all-balances`

---

## 4. 全量命令清单（60 条，逐条精确 Usage）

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
