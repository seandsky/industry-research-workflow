#!/bin/bash
# 初始化新行业研究目录
# 用法: bash init-industry.sh "AI-Industry" "AI行业"
# 结果: 在 Obsidian vault 下创建目录结构 + 用 claude/codex 生成初始内容

set -e

INDUSTRY_DIR="$1"
INDUSTRY_NAME="$2"

if [ -z "$INDUSTRY_DIR" ]; then
  echo "用法: bash init-industry.sh <目录名> [行业中文名]"
  echo "示例: bash init-industry.sh Weight-Loss-Supplement '美国减肥补充剂'"
  exit 1
fi

OBSIDIAN_VAULT="${OBSIDIAN_VAULT:-$HOME/Documents/Obsidian}"
TARGET="$OBSIDIAN_VAULT/$INDUSTRY_DIR"

echo "📁 创建行业目录: $TARGET"

mkdir -p "$TARGET"/{Brands,Products,Keywords,Communities,Influencers,Competitors,Business-Models,Supply-Chain,Regulations,Trends,Opportunities,Pain-Points,Content-Channels,Sources}

# 创建 README
cat > "$TARGET/README.md" << EOF
# ${INDUSTRY_NAME:-$INDUSTRY_DIR} 行业研究

## 目录结构

| 目录 | 说明 |
|------|------|
| Brands/ | 品牌数据库 |
| Products/ | 产品数据库 |
| Keywords/ | 关键词数据库 |
| Communities/ | 社区/论坛 |
| Influencers/ | KOL |
| Competitors/ | 竞品分析 |
| Business-Models/ | 商业模式 |
| Supply-Chain/ | 供应链 |
| Regulations/ | 监管法规 |
| Trends/ | 行业趋势 |
| Opportunities/ | 机会分析 |
| Pain-Points/ | 用户痛点 |
| Content-Channels/ | 内容渠道 |
| Sources/ | 信息源 |

## 使用方法

1. 运行 \`claude\` 或 \`codex\` 生成各目录初始内容
2. 先建行业地图 → 再填充数据库 → 再拆竞品
3. 每周更新 Trends/ 和 Opportunities/
EOF

echo "✅ 目录创建完成"
echo ""
echo "下一步：在 Claude Code 中运行："
echo ""
echo "  claude '研究${INDUSTRY_NAME:-$INDUSTRY_DIR}行业。为 $INDUSTRY_DIR/ 下每个子目录创建初始Markdown文件，包含该行业的基础信息和关键数据。'"
echo ""
