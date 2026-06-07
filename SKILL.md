---
name: industry-research-workflow
description: "5步行业研究法：1小时内用 AI 进入陌生行业并建立完整的行业认知系统。基于 @aronhouyu 的 Codex 行业研究法，适配 Hermes + Claude Code/Codex CLI。"
version: 1.0.0
author: aronhouyu + hermes(deepseek-v4-flash) + aiworkrr
tags: [industry-research, competitive-analysis, content-research, knowledge-base, obsidian, research-workflow]
---

# 行业研究工作流 (Industry Research Workflow)

在 1 小时内用 AI 进入一个陌生行业，建立完整的行业操作系统。

## 核心理念

不是获得信息，而是建立结构。把零散信息变成可增长的认知资产。

**最终产出：**
```
Industry OS/
├── 行业数据库 (Brands, Products, Keywords, Pain Points)
├── 竞品数据库 (Website, SEO, Blog, Social)
├── 内容数据库 (Exposure, Growth, Save, Conversion, Personal Brand)
├── 用户数据库 (Reddit/论坛痛点和需求)
├── 关键词数据库 (Commercial, Informational, Comparison, Review)
└── 行业知识地图 (树状结构 → 网络结构 → 机会地图)
```

---

## 前置准备

- **Claude Code** 或 **Codex CLI**（文中用 Codex，同样适用于 Claude Code）
- **Obsidian**（本地知识库）
- 工作目录：在 Obsidian vault 下创建行业研究目录

## 第一步：建立行业数据库

> 目标：创建结构化的行业基础数据，而不是零散的文章收藏。

### 1.1 建目录结构

直接让 Claude Code 创建：

```
claude "研究{行业名称}。输出完整目录结构，并为每个目录创建 Markdown 文件。所有内容适合导入 Obsidian。"
```

标准目录结构：

```
{Industry-Name}/
├── Brands/           # 品牌数据库
├── Products/         # 产品数据库
├── Keywords/         # 关键词数据库
├── Communities/      # 社区/论坛
├── Influencers/      # 行业KOL
├── Competitors/      # 竞品分析
├── Business-Models/  # 商业模式
├── Supply-Chain/     # 供应链
├── Regulations/      # 监管法规
├── Trends/           # 行业趋势
└── Opportunities/    # 机会分析
```

### 1.2 品牌数据库

让 AI 整理 Top 100 品牌：

```
整理{行业}行业Top100品牌。输出每个品牌的：
- 品牌名称、官网
- 主要产品、价格区间
- 销售渠道、估计规模
- 核心卖点、创始人背景
- 社媒账号
```

### 1.3 产品数据库

```
统计{行业}主要产品类型，按市场规模排序。对每个产品类型继续拆解：
- 成分/技术/实现方式
- 用户评价（优点+缺点）
- 爆款品牌
- 市场规模
```

### 1.4 用户痛点数据库（高价值）

```
统计Reddit/{社区}关于{行业}的讨论。整理：
- 高频抱怨
- 高频需求
- 高频问题
- 用户目标
```

### 1.5 流量/内容渠道数据库

```
整理{行业}的：
- YouTube头部频道
- TikTok头部账号
- Instagram头部账号
- X/Twitter头部账号
- Newsletter
统计每个渠道：播放最高、点赞最高、评论最高、转发最高的内容类型
```

### 1.6 关键词数据库

```
整理{行业}的：
- Google关键词
- Amazon关键词（电商场景）
- Reddit关键词
- YouTube关键词
- TikTok关键词
分类：Commercial | Informational | Comparison | Review | Buying Intent
```

---

## 第二步：反向拆解赚钱逻辑

> 核心方法：先拆同行，不要自己摸索。同行已经替你交过学费了。

### 2.1 竞品网站结构分析

把竞品网站 URL 给 AI：

```
分析这个网站：{URL}

输出：
1. 导航结构（导航栏就是老板的大脑）
2. 产品分类
3. Collection结构（成交路径）
4. Product Tag结构（用户搜索方式）
5. Footer结构
6. Blog结构
7. SEO结构（他们在抢什么关键词）
8. Landing Page结构
```

### 2.2 拆 SEO 结构

```
分析{竞品域名}的SEO策略：
- Top 10 ... 类型文章
- Best ... 类型文章
- Review ... 类型文章
- VS ... 类型文章
- How To ... 类型文章
统计行业流量词分布
```

### 2.3 拆 Blog 内容

```
抓取{竞品}最近一年所有Blog：
- 浏览量最高
- 更新频率最高
- 出现次数最高的关键词
- 内部链接最多的文章
输出：blog-analysis.md
```

### 2.4 拆社交媒体

```
统计{竞品}各社媒平台表现：
- YouTube / TikTok / Instagram / X / Facebook
按维度分类：曝光型 | 涨粉型 | 收藏型 | 转化型 | 人设型
输出：社交媒体上有哪些内容格式、为什么会爆、多久爆一次
```

### 2.5 输出竞品数据库

分析完 10 个竞品后，形成：

```
Competitor Database/
├── Website-Structure/
├── Product-Structure/
├── Collection-Structure/
├── Tag-Structure/
├── SEO-Structure/
├── Blog-Structure/
├── Social-Structure/
└── Content-Structure/
```

---

## 第三步：研究行业内容生态

> 不要研究一个账号，要研究 100 个账号。内容本身就是生产资料。

### 3.1 建立内容账号数据库

```
整理{行业}领域100个账号。平台包括：
- YouTube / X / TikTok / Instagram / Newsletter
输出每个：账号名称、粉丝数、更新频率、主要内容方向、变现模式
```

### 3.2 找出流量收割机

```
分析最近90天内容。输出：
- 点赞最高Top100
- 评论最高Top100
- 转发最高Top100
- 播放最高Top100
```

### 3.3 给内容分类（核心步骤）

| 类型 | 特点 | 举例 |
|------|------|------|
| **曝光型** | 观点强、争议大、易传播 | 行业吐槽、争议观点 |
| **涨粉型** | 资源推荐、合集型 | 10个XX工具、50个XX资源 |
| **收藏型** | SOP、模板、工作流 | 如何用XX做XX |
| **转化型** | 展示结果、案例、收益 | 30天获得XX访问、赚到第一笔 |
| **人设型** | 故事、经历、踩坑、复盘 | 运营X个月踩过哪些坑 |

### 3.4 找出重复规律

分析 1000+ 条内容后，找出：
- 哪些选题反复爆
- 哪些结构反复爆
- 哪些标题反复爆
- 哪些内容类型反复爆

> 一次爆可能是运气，十次爆一定是规律。

### 3.5 建立内容系统

```
Content System/
├── Exposure/     # 曝光型内容库
├── Growth/       # 涨粉型内容库
├── Save/         # 收藏型内容库
├── Conversion/   # 转化型内容库
└── Personal Brand/ # 人设型内容库
```

---

## 第四步：建立行业知识地图

> 解决"信息太多脑子乱"的问题。数据库解决存储，地图解决理解。

### 4.1 先画一级地图

```
帮我拆解{行业}。输出：
- 一级目录
- 二级目录
- 三级目录
使用Markdown树状结构展示。
```

### 4.2 逐层拆解

对每个一级节点继续拆到三级。示例（AI行业）：

```
AI Industry/
├── Models/
│   ├── LLM
│   ├── Multimodal
│   ├── Image
│   ├── Video
│   └── Audio
├── Applications/
├── Infrastructure/
└── ...
```

### 4.3 建立知识卡片

对每个节点自动创建：

```
Knowledge Map/
├── Agent/
│   ├── overview.md
│   ├── companies.md
│   ├── tools.md
│   ├── trends.md
│   └── opportunities.md
├── Coding/
└── ...
```

### 4.4 建立行业连接（网络结构）

从树状结构升级为网络结构。找出上下游关系：

```
Model → Agent → Workflow → Enterprise
GPU → Training → Model → Application → Revenue
```

### 4.5 机会地图（最高价值）

```
根据当前{行业}地图，分析：
- 哪些领域竞争最激烈
- 哪些领域增长最快
- 哪些领域创业机会最大
- 哪些领域内容供给不足
```

---

## 第五步：做成私有知识系统（持续增长）

> 行业会变，数据库也要自己成长。从搜索模式切换到订阅模式。

### 5.1 建立行业信息源

```
整理{行业}的：
- Top 50 YouTube频道
- Top 50 X账号
- Top 50 Newsletter
- Top 50 Reddit社区
- Top 50 Blog
```

### 5.2 建立 RSS 监控

将以下类型信息源接入 RSS：
- 官方 Blog（OpenAI/Anthropic/Shopify 等）
- 行业媒体
- 竞品 Blog
- Newsletter

### 5.3 建立竞品监控

让 AI 每周统计：
```
最近新增产品
最近新增Collection
最近新增Landing Page
最近新增Blog
最近新增关键词
输出：weekly-competitor-report.md
```

### 5.4 建立内容监控

每天监控 100 个账号的：
- 点赞增长最快
- 转发增长最快
- 评论增长最快
- 播放增长最快

自动归档到 `Trending Content/`。

### 5.5 自动生成行业周报

让 AI 每周输出：
```
本周行业动态
哪些产品火了
哪些内容爆了
哪些公司融资了
哪些机会出现了
哪些趋势值得关注
输出：Weekly Intelligence Report
```

### 5.6 最终架构

```
Industry OS/
├── Database/       # 行业数据库
├── Intelligence/   # 情报分析
├── Monitoring/     # 监控系统
├── Roadmap/        # 行业地图（持续更新）
├── Opportunities/  # 机会清单
└── Weekly-Reports/ # 周报存档
```

信息流：
```
信息源 → 数据库 → 知识地图 → 情报系统 → 机会发现
```

---

## 常见陷阱

| 陷阱 | 正确做法 |
|------|----------|
| 收藏 200 个链接但不整理 | 建目录结构，每份信息都有位置 |
| 只研究 3-5 个竞品 | 至少分析 10 个竞品才能看到规律 |
| 只看爆款数据不看分类 | 分类比数据更重要（曝光/涨粉/收藏/转化/人设） |
| 建完数据库就不更新了 | 切换到订阅模式，让数据库自己成长 |
| 只研究产品不研究内容 | 内容 = 流量 = 订单，内容本身就是生产资料 |
| 信息零散无结构 | 先建行业地图，再往里填充信息 |

---

---

## Hermes 执行工作流（delegate_task 并行模式）

在 Hermes 环境中，用 `delegate_task` 并行加速比单线程 Claude Code 更高效：

### 标准执行顺序

```
1.  init-industry.sh → 创建目录结构
2.  delegate_task(并行) → Step1(品牌/产品/商业模式) + Step2-3(痛点/关键词/竞品)
3.  编译报告 → 合并并行产出为完整报告
4.  保存数据库 → 写入 Obsidian 目录
```

### 并行分工建议

| 子任务 | 研究内容 | 预计耗时 |
|--------|---------|---------|
| Task A | 品牌数据库 + 产品分类 + 商业模式 + 技术供应链 + 法规 | 2-3min |
| Task B | 用户痛点(Reddit/G2) + 关键词矩阵 + 内容渠道 + 竞品分析 | 3-5min |

> **注意**：`delegate_task` 超时默认 600s。如果子任务 5min 内未返回，补一个定向搜索子任务补充缺失部分，不要重跑整个任务。

### 报告编译

并行任务返回后，合并两路产出为一份完整报告，覆盖：
- 行业知识地图（树状 → 网络结构）
- Step 1-3 数据库（合并两个子任务的产出）
- 机会地图（Step 4 核心产出，从数据中提炼）
- 数据架构总览（Step 5，可导入 Obsidian 的目录结构）

最终报告写入 industry 目录下的 `{Industry}-Industry-Report.md`。

---

## 适配说明

- 原帖使用 **Codex CLI**，本技能适配 **Claude Code** / **Codex CLI** / **Hermes delegate_task** 均可
- 所有输出格式为 Markdown，直接导入 Obsidian
- 数据库目录可跨行业复用模板
- 配合脚本 `scripts/init-industry.sh` 一键初始化目录结构（详见该文件）
- 周报/监控部分可配合 Hermes cronjob 实现自动化
