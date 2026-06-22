# 🚀 Claude Code 2026 终极全家桶 — 一键白嫖 85% Token

<p align="center">
  <b>省 60-85% Token | 代码质量翻倍 | 全自动 · 零配置 · 小白友好</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/平台-Windows%20%7C%20macOS%20%7C%20Linux-blue" alt="platform">
  <img src="https://img.shields.io/badge/Claude%20Code-2026-brightgreen" alt="claude code 2026">
  <img src="https://img.shields.io/badge/插件数-6个顶级开源项目-orange" alt="6 plugins">
  <img src="https://img.shields.io/badge/Token节省-60--85%25-red" alt="save 85%">
  <img src="https://img.shields.io/badge/协议-MIT-yellow" alt="MIT">
</p>

---

## 🤔 这啥？

用 Claude Code 写代码，Token 烧得飞快？装插件要看英文文档、改 JSON、排查冲突？

**这个仓库 = 一条命令，6 个顶级开源项目 + 底层调参全部配好。**

不用学、不用选、不用担心冲突。双击运行，完事。

---

## 📦 全家桶里有什么

| 组件 | GitHub Stars | 作用 | 省多少 |
|------|-------------|------|--------|
| **settings.json 底层调参** | — | Sonnet 默认 + 思考限制 + 缓存延长 + 自动清理 | **60-80%** |
| **Caveman** | 75,000+ | 让 Claude 说话变简洁，去啰嗦留干货 | **65% 输出** |
| **Pith** | 社区验证 | 自动压缩文件读取和命令输出 | **88-92% 输入** |
| **Superpowers** | 235,000+ | 14 个开发技能：TDD、系统调试、代码审查、并行开发 | **质量翻倍** |
| **Planning with Files** | 23,700+ | 任务计划存磁盘，对话清空/崩溃不丢进度 | **不怕断片** |
| **Anthropic 官方技能** | 152,000+ | skill-creator + webapp-testing + frontend-design | **零冲突互补** |

---

## 🚀 怎么用

### Windows（推荐）
```
右键 install.ps1 → "使用 PowerShell 运行" → 一路回车
```

### Mac / Linux
```bash
git clone https://github.com/ziyulisiyuan/claude-code-allinone.git
cd claude-code-allinone
bash install.sh
```

### 极简3步
```bash
# 1. 下载这个仓库（点绿色 Code 按钮 → Download ZIP）
# 2. 解压
# 3. 双击 install.ps1（Windows）或 bash install.sh（Mac）
```

---

## 🎯 装完什么效果

下次打开 Claude Code（`cd` 到项目目录，输入 `claude`）：

- ✅ 默认用 Sonnet（便宜 60%，80% 的活一样干）
- ✅ 遇到复杂任务自动建议切 Opus
- ✅ 我说话直接给结论，不啰嗦
- ✅ 读文件、跑命令的输出自动压缩
- ✅ 复杂任务自动写计划、按步执行
- ✅ 上下文满了自动清理
- ✅ 聊 15 轮+ 主动提醒你压缩

**你只管写代码，省钱的事全家桶自动管。**

---

## ❓ 常见问题

### 会冲突吗？
不会。6 个组件各管各的：底层调参管设置、Caveman 管输出、Pith 管输入、Superpowers 管方法论、Planning 管持久化、Anthropic 官方技能管文档/测试/设计。互不碰面。

### 能卸载吗？
能。每个都可独立卸载：
```bash
claude plugin uninstall caveman@caveman
claude plugin uninstall superpowers@claude-plugins-official
claude plugin uninstall planning-with-files@planning-with-files
```
Pith：`/pith uninstall`

### 要钱吗？
全家桶本身 MIT 协议，永久免费。里面引用的 6 个项目也都是 MIT/Apache 开源协议。

### 我是小白，能用吗？
这就是给小白设计的。不需要理解 JSON、Token、插件这些词。双击 → 回车 → 完成。

### 为什么叫"全家桶"？
因为把最常用的 6 个东西打包好了——就像你去肯德基点全家桶，不用一样一样单点。

---

## 📂 文件结构

```
claude-code-allinone/
├── README.md         ← 你正在看
├── install.ps1       ← Windows 安装脚本
├── install.sh        ← Mac/Linux 安装脚本
├── settings.json     ← Claude Code 优化配置
├── CLAUDE.md         ← 项目模板
└── .claudeignore     ← 垃圾文件屏蔽
```

---

## ⚖️ 法律声明

本仓库是一个**安装脚本集合**（metapackage / dotfiles），不包含任何第三方项目的源代码或二进制文件。安装过程从各项目的官方 GitHub 仓库下载，每个项目保留其原始许可证：

| 项目 | 作者 | 许可 |
|------|------|------|
| Caveman | [JuliusBrussee](https://github.com/JuliusBrussee/caveman) | MIT |
| Pith | [abhisekjha](https://github.com/abhisekjha/pith) | MIT |
| Superpowers | [obra](https://github.com/obra/superpowers) | MIT |
| Planning with Files | [OthmanAdi](https://github.com/OthmanAdi/planning-with-files) | MIT |
| Anthropic 官方技能 | [anthropics](https://github.com/anthropics/skills) | MIT |

使用本脚本即表示你同意各项目的原始许可条款。

---

## 🙏 致谢

感谢以上 5 个开源项目的作者。没有他们，这个全家桶就不存在。如果你觉得有用，请给这些项目点个 Star：

- ⭐ [Caveman](https://github.com/JuliusBrussee/caveman)
- ⭐ [Pith](https://github.com/abhisekjha/pith)
- ⭐ [Superpowers](https://github.com/obra/superpowers)
- ⭐ [Planning with Files](https://github.com/OthmanAdi/planning-with-files)
- ⭐ [Anthropic 官方技能](https://github.com/anthropics/skills)

