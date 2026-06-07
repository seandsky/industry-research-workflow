# Industry Research Workflow

> 5 步行业研究法：1 小时内用 AI 进入陌生行业，建立完整的行业认知系统。

基于 [@aronhouyu](https://x.com/aronhouyu) 的 Codex 行业研究法，适配 **Claude Code** / **Codex CLI** / **Hermes delegate_task**。

## 核心理念

不是获得信息，而是建立结构。把零散信息变成可增长的认知资产。

**最终产出 —— 一个可自我进化的行业操作系统：**

```
Industry OS/
├── Database/       # 行业数据库（品牌、产品、关键词、痛点）
├── Intelligence/   # 竞品情报（网站、SEO、Blog、社媒）
├── Monitoring/     # 监控系统（RSS、竞品、内容趋势）
├── Roadmap/        # 行业知识地图（树状 → 网络 → 机会地图）
├── Opportunities/  # 机会清单
└── Weekly-Reports/ # 周报存档
```

信息流：`信息源 → 数据库 → 知识地图 → 情报系统 → 机会发现`

## 五步工作流

| 步骤 | 内容 | 目标 |
|------|------|------|
| **Step 1** | 建立行业数据库 | 品牌、产品、关键词、用户痛点、内容渠道的结构化数据 |
| **Step 2** | 反向拆解赚钱逻辑 | 拆竞品网站结构、SEO、Blog、社交媒体，找到已验证的路径 |
| **Step 3** | 研究行业内容生态 | 分析 100+ 账号，按曝光/涨粉/收藏/转化/人设五类归类 |
| **Step 4** | 建立行业知识地图 | 树状结构 → 网络结构 → 机会地图 |
| **Step 5** | 做成私有知识系统 | RSS 监控 + 竞品监控 + 内容监控 + 自动周报 |

## 安装

将本仓库克隆到 Claude Code 的 skills 目录：

```bash
git clone https://github.com/YOUR_USERNAME/industry-research-workflow \
  ~/.claude/skills/industry-research-workflow
```

或者直接复制 `SKILL.md` 到任意 Claude Code 能发现的 skill 路径。

## 快速开始

### 前置要求

- **Claude Code** 或 **Codex CLI**
- **Obsidian**（本地知识库）
- 在 Obsidian vault 下创建工作目录

### 一键初始化

```bash
# 默认 vault 路径: ~/Documents/Obsidian
bash scripts/init-industry.sh "AI-Industry" "AI行业"

# 自定义 vault 路径
OBSIDIAN_VAULT=/path/to/your/vault bash scripts/init-industry.sh "AI-Industry" "AI行业"
```

```bash
# 创建行业目录结构
bash scripts/init-industry.sh "AI-Industry" "AI行业"
```

### Claude Code 快速启动

```bash
claude "研究AI行业。输出完整目录结构，并为每个目录创建 Markdown 文件。所有内容适合导入 Obsidian。"
```

### Hermes 并行模式

```
1. init-industry.sh → 创建目录结构
2. delegate_task(并行) → Task A(品牌/产品/商业模式) + Task B(痛点/关键词/竞品)
3. 编译报告 → 合并并行产出
4. 保存数据库 → 写入 Obsidian
```

## 目录结构

```
{Industry-Name}/
├── Brands/            # 品牌数据库
├── Products/          # 产品数据库
├── Keywords/          # 关键词数据库
├── Communities/       # 社区/论坛
├── Influencers/       # 行业 KOL
├── Competitors/       # 竞品分析
├── Business-Models/   # 商业模式
├── Supply-Chain/      # 供应链
├── Regulations/       # 监管法规
├── Trends/            # 行业趋势
├── Opportunities/     # 机会分析
├── Pain-Points/       # 用户痛点
├── Content-Channels/  # 内容渠道
└── Sources/           # 信息源
```

## 常见陷阱

| 陷阱 | 正确做法 |
|------|----------|
| 收藏 200 个链接但不整理 | 建目录结构，每份信息都有位置 |
| 只研究 3-5 个竞品 | 至少分析 10 个竞品才能看到规律 |
| 只看爆款数据不看分类 | 分类比数据更重要（曝光/涨粉/收藏/转化/人设） |
| 建完数据库就不更新了 | 切换到订阅模式，让数据库自己成长 |
| 只研究产品不研究内容 | 内容 = 流量 = 订单，内容本身就是生产资料 |
| 信息零散无结构 | 先建行业地图，再往里填充信息 |

## 文件说明

- `SKILL.md` —— 完整工作流定义（Claude Code skill 格式）
- `scripts/init-industry.sh` —— 一键初始化行业目录的 shell 脚本

## 致谢

- 原方法论作者：[@aronhouyu](https://x.com/aronhouyu)
- 来源：[如何用 Codex 在 1 小时内进入一个陌生行业（完整版）](https://x.com/aronhouyu)

## License

MIT
