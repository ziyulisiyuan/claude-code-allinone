# Claude Code 全家桶 · 一键安装
# GitHub: https://github.com/ziyulisiyuan/claude-code-allinone
# 6 个顶级开源项目 + 底层调参，一条命令搞定

Write-Host "`n  Claude Code 2026 终极全家桶" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  省 60-85% Token | 代码质量提升 | 全自动生效`n" -ForegroundColor White

# check claude
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Host "[✗] 未检测到 Claude Code → https://claude.ai/code" -ForegroundColor Red
    pause; exit 1
}
Write-Host "[✓] Claude Code 已安装" -ForegroundColor Green

# settings
Write-Host "`n[1/6] 底层调参..." -ForegroundColor Yellow
$cdir = "$env:USERPROFILE\.claude"
New-Item -ItemType Directory -Force -Path $cdir | Out-Null
$sfile = "$cdir\settings.json"
$new = Get-Content "$PSScriptRoot\settings.json" -Raw -Encoding UTF8 | ConvertFrom-Json
$old = @{}
if (Test-Path $sfile) { try { $old = Get-Content $sfile -Raw -Encoding UTF8 | ConvertFrom-Json } catch {} }
foreach ($p in $new.PSObject.Properties) {
    if (-not ($old.PSObject.Properties | Where-Object { $_.Name -eq $p.Name })) {
        $old | Add-Member -MemberType NoteProperty -Name $p.Name -Value $p.Value -Force
    }
}
if ($new.env) {
    if (-not $old.env) { $old | Add-Member -MemberType NoteProperty -Name "env" -Value @{} -Force }
    foreach ($ep in $new.env.PSObject.Properties) {
        if (-not ($old.env.PSObject.Properties | Where-Object { $_.Name -eq $ep.Name })) {
            $old.env | Add-Member -MemberType NoteProperty -Name $ep.Name -Value $ep.Value -Force
        }
    }
}
$old | ConvertTo-Json -Depth 10 | Set-Content $sfile -Encoding UTF8
Write-Host "  Model→Sonnet | Think→10K | SubAgent→Haiku | Cache→1h | Compact→60%" -ForegroundColor Gray
Write-Host "[✓] settings.json 合并完成" -ForegroundColor Green

# project files
Write-Host "`n[2/6] 项目配置文件..." -ForegroundColor Yellow
$target = Read-Host "  项目目录路径（回车=当前目录）"
if (-not $target) { $target = (Get-Location).Path }
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item "$PSScriptRoot\CLAUDE.md" "$target\CLAUDE.md" -Force
Copy-Item "$PSScriptRoot\.claudeignore" "$target\.claudeignore" -Force
Write-Host "[✓] CLAUDE.md + .claudeignore → $target" -ForegroundColor Green

# Caveman
Write-Host "`n[3/6] Caveman（输出压缩 65%）..." -ForegroundColor Yellow
try {
    claude plugin marketplace add JuliusBrussee/caveman 2>$null
    claude plugin install caveman@caveman 2>$null
    Write-Host "[✓] Caveman 安装完成（75K+ GitHub Stars）" -ForegroundColor Green
} catch {
    Write-Host "[!] Caveman 安装失败，可稍后手动装" -ForegroundColor Yellow
}

# Superpowers
Write-Host "`n[4/6] Superpowers（14 个开发技能）..." -ForegroundColor Yellow
try {
    claude plugin install superpowers@claude-plugins-official 2>$null
    Write-Host "[✓] Superpowers 安装完成（235K+ GitHub Stars）" -ForegroundColor Green
} catch {
    Write-Host "[!] Superpowers 安装失败，可稍后手动装" -ForegroundColor Yellow
}

# Planning with Files
Write-Host "`n[5/6] Planning with Files（计划持久化）..." -ForegroundColor Yellow
try {
    claude plugin marketplace add OthmanAdi/planning-with-files 2>$null
    claude plugin install planning-with-files@planning-with-files 2>$null
    Write-Host "[✓] Planning with Files 安装完成（23.7K+ GitHub Stars）" -ForegroundColor Green
} catch {
    Write-Host "[!] Planning with Files 安装失败，可稍后手动装" -ForegroundColor Yellow
}

# Pith
Write-Host "`n[6/6] Pith（输入压缩 88-92%）..." -ForegroundColor Yellow
$hasBash = Get-Command bash -ErrorAction SilentlyContinue
if ($hasBash) {
    try {
        bash -c "bash <(curl -s https://raw.githubusercontent.com/abhisekjha/pith/main/install.sh)" 2>$null
        Write-Host "[✓] Pith 安装完成" -ForegroundColor Green
    } catch {
        Write-Host "[!] Pith 安装失败（可能需要 Git Bash）" -ForegroundColor Yellow
    }
} else {
    Write-Host "[!] 未检测到 Git Bash，跳过 Pith" -ForegroundColor Yellow
    Write-Host "   装完 Git Bash 后运行：bash <(curl -s https://raw.githubusercontent.com/abhisekjha/pith/main/install.sh)" -ForegroundColor Gray
}

# Anthropic official skills
Write-Host "`n[7/7] Anthropic 官方技能..." -ForegroundColor Yellow
try {
    claude plugin marketplace add anthropics/skills 2>$null
    $askills = "$env:USERPROFILE\.claude\skills"
    $amarket = "$env:USERPROFILE\.claude\plugins\marketplaces\anthropic-agent-skills\skills"
    New-Item -ItemType Directory -Force -Path $askills | Out-Null
    @("skill-creator","webapp-testing","frontend-design") | ForEach-Object {
        New-Item -ItemType Directory -Force -Path "$askills\$_" | Out-Null
        Copy-Item "$amarket\$_\SKILL.md" "$askills\$_\SKILL.md" -Force -ErrorAction SilentlyContinue
        Write-Host "  ✓ $_" -ForegroundColor Gray
    }
    Write-Host "[✓] 3 个官方技能安装完成（152K+ GitHub Stars）" -ForegroundColor Green
} catch {
    Write-Host "[!] 官方技能安装失败，可稍后手动装" -ForegroundColor Yellow
}

# done
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  全家桶安装完成！" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "`n  下次打开 Claude Code 全部自动生效：`n" -ForegroundColor White
Write-Host "  ✓ 默认 Sonnet → 省 60% 基础费" -ForegroundColor Gray
Write-Host "  ✓ 思考限制 10K → 省 70% 思考费" -ForegroundColor Gray
Write-Host "  ✓ 小助手 Haiku → 省 80% 子任务费" -ForegroundColor Gray
Write-Host "  ✓ Caveman 精简输出 → 省 65% 输出费" -ForegroundColor Gray
Write-Host "  ✓ Pith 压缩输入 → 省 88-92% 读取费" -ForegroundColor Gray
Write-Host "  ✓ Superpowers → TDD + 系统调试 + 代码审查" -ForegroundColor Gray
Write-Host "  ✓ Planning with Files → 计划存盘，不怕崩溃" -ForegroundColor Gray
Write-Host "  ✓ Anthropic 官方技能 → skill-creator + webapp-testing + frontend-design" -ForegroundColor Gray
Write-Host ""
pause
