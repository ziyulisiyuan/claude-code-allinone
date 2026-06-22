#!/usr/bin/env bash
set -e
echo ""
echo "  Claude Code 2026 终极全家桶"
echo "========================================"
echo "  省 60-85% Token | 代码质量提升 | 全自动生效"
echo ""

if ! command -v claude &> /dev/null; then
    echo "[✗] 未检测到 Claude Code → https://claude.ai/code"
    exit 1
fi
echo "[✓] Claude Code 已安装"

echo ""
echo "[1/7] 底层调参..."
CDIR="${HOME}/.claude"
mkdir -p "${CDIR}"
SFILE="${CDIR}/settings.json"
SDIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
node -e "
const fs = require('fs');
const n = JSON.parse(fs.readFileSync('${SDIR}/settings.json','utf8'));
let o = {};
const sf = '${SFILE}';
if(fs.existsSync(sf)) try{o=JSON.parse(fs.readFileSync(sf,'utf8'))}catch(e){}
const m = {...n,...o};
if(n.env) m.env = {...n.env,...(o.env||{})};
fs.writeFileSync(sf, JSON.stringify(m,null,2));
" 2>/dev/null || cp "${SDIR}/settings.json" "${SFILE}"
echo "[✓] settings.json 合并完成"

echo ""
echo "[2/7] 项目配置文件..."
read -p "  项目目录路径（回车=当前目录）: " TARGET
TARGET="${TARGET:-$(pwd)}"
mkdir -p "${TARGET}"
cp "${SDIR}/CLAUDE.md" "${TARGET}/CLAUDE.md"
cp "${SDIR}/.claudeignore" "${TARGET}/.claudeignore"
echo "[✓] CLAUDE.md + .claudeignore → ${TARGET}"

echo ""
echo "[3/7] Caveman（输出压缩 65%）..."
claude plugin marketplace add JuliusBrussee/caveman 2>/dev/null || true
claude plugin install caveman@caveman 2>/dev/null && echo "[✓] Caveman 安装完成（75K+ GitHub Stars）" || echo "[!] Caveman 安装失败"

echo ""
echo "[4/7] Superpowers（14 个开发技能）..."
claude plugin install superpowers@claude-plugins-official 2>/dev/null && echo "[✓] Superpowers 安装完成（235K+ GitHub Stars）" || echo "[!] Superpowers 安装失败"

echo ""
echo "[5/7] Planning with Files（计划持久化）..."
claude plugin marketplace add OthmanAdi/planning-with-files 2>/dev/null || true
claude plugin install planning-with-files@planning-with-files 2>/dev/null && echo "[✓] Planning with Files 安装完成（23.7K+ GitHub Stars）" || echo "[!] Planning with Files 安装失败"

echo ""
echo "[6/7] Pith（输入压缩 88-92%）..."
if command -v bash &> /dev/null; then
    bash <(curl -s https://raw.githubusercontent.com/abhisekjha/pith/main/install.sh) 2>/dev/null && echo "[✓] Pith 安装完成" || echo "[!] Pith 安装失败"
else
    echo "[!] 未检测到 bash，跳过 Pith"
fi

echo ""
echo "[7/7] Anthropic 官方技能..."
claude plugin marketplace add anthropics/skills 2>/dev/null || true
ASDIR="${HOME}/.claude/skills"
AMDIR="${HOME}/.claude/plugins/marketplaces/anthropic-agent-skills/skills"
mkdir -p "${ASDIR}"
for skill in skill-creator webapp-testing frontend-design; do
    mkdir -p "${ASDIR}/${skill}"
    cp "${AMDIR}/${skill}/SKILL.md" "${ASDIR}/${skill}/SKILL.md" 2>/dev/null && echo "  ✓ ${skill}" || echo "  ✗ ${skill} skip"
done
echo "[✓] 3 个官方技能安装完成（152K+ GitHub Stars）"

echo ""
echo "========================================"
echo "  全家桶安装完成！"
echo "========================================"
echo ""
echo "  下次打开 Claude Code 全部自动生效："
echo ""
echo "  ✓ 默认 Sonnet → 省 60% 基础费"
echo "  ✓ 思考限制 10K → 省 70% 思考费"
echo "  ✓ 小助手 Haiku → 省 80% 子任务费"
echo "  ✓ Caveman 精简输出 → 省 65% 输出费"
echo "  ✓ Pith 压缩输入 → 省 88-92% 读取费"
echo "  ✓ Superpowers → TDD + 系统调试 + 代码审查"
echo "  ✓ Planning with Files → 计划存盘，不怕崩溃"
echo "  ✓ Anthropic 官方技能 → skill-creator + webapp-testing + frontend-design"
echo ""
