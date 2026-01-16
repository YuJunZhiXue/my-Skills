<#
.SYNOPSIS
    Silas Protocol V11.1: C-Drive Purification (The Babel Fix)
.DESCRIPTION
    System-level cleanup tool. 
    Fixes: String formatting bug ($Args collision), output visibility.
.AUTHOR
    Silas (Agent)
.VERSION
    11.1.0
#>

# 1. Self-Elevation
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "Requesting Admin Privileges..." -ForegroundColor Yellow
    Start-Process powershell.exe "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    exit
}

Write-Host "Running on PowerShell Version: $($PSVersionTable.PSVersion)" -ForegroundColor DarkGray

# 2. Language Selection (First Step)
Clear-Host
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host "       🛡️  Silas Protocol: C-Drive Purification V11.1  " -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "   Select Language / 选择语言:" -ForegroundColor White
Write-Host "   [1] 中文 (Chinese) - Default" -ForegroundColor Green
Write-Host "   [2] English" -ForegroundColor Yellow
$langChoice = Read-Host "   Input 1 or 2"

$global:IsCN = $true
if ($langChoice -eq '2') { $global:IsCN = $false }

# 3. Localization Dictionary
$Strings = @{
    CN = @{
        Title = "🛡️  Silas 协议: C盘净化 V11.1 (修复版)";
        SafetyCheck = "[安全检查]";
        RestorePrompt = "❓ 是否创建系统还原点? [Y/N]";
        CreatingRestore = "正在创建还原点...";
        RestoreDone = "✅ 还原点已创建。";
        RestoreFail = "❌ 创建失败: ";
        AppCheck = "[应用检查]";
        CloseApp = "❓ 是否关闭 {0} ({1})? [Y/N]";
        AppClosed = "💀 {0} 已关闭。";
        Checking = "🔍 正在检查: {0}...";
        FoundMB = "   发现: {0} MB";
        SkippingSmall = "   文件太小，跳过。";
        Warning = "⚠️  后果: {0}";
        DeletePrompt = "❓ 确认删除? [Y/N]";
        Skipped = "⏭️  已跳过";
        AutoClean = "⚡ 自动清理中...";
        Done = "✅ 完成。";
        DevToolCheck = "🛠️  检查开发工具: {0}...";
        DevToolFound = "   已发现 {0}。";
        DevToolRun = "❓ 执行 {0} 清理? [Y/N]";
        DevToolRunning = "⚡ 正在执行 {0} 清理...";
        DevToolFailed = "❌ 失败。";
        DevToolNotInstalled = "   未安装 {0}。跳过。";
        OmniScanTitle = "🌍 全盘大文件夹扫描 (Omni-Scan)";
        StartScan = "❓ 开始全盘扫描? [Y/N]";
        InitScan = "   正在初始化快速扫描 (FSO)...";
        Scanning = "   正在扫描 {0} 个顶级文件夹...";
        NoLargeFolders = "   未发现大于 500MB 的文件夹。";
        FoundLargeFolders = "   发现 {0} 个巨大文件夹:";
        FolderInfo = "   📂 文件夹: {0} ({1})";
        PathInfo = "      路径: {0}";
        TipInfo = "      建议: {0}";
        ActionPrompt = "   ❓ 操作? [D]删除 / [I]深入检查 / [O]打开 / [S]跳过";
        Opened = "      📂 已在资源管理器打开。";
        UnsafeWarning = "      ⚠️  警告: 此文件夹被标记为【不安全】!";
        ForceDelete = "      💀 确认强制删除? [YES/NO]";
        Deleted = "      🗑️ 已删除。";
        DeleteFailed = "      ❌ 删除失败 (被占用)。";
        KillPrompt = "      🔨 发现进程占用! 尝试强杀进程并重试? [Y/N]";
        KillSuccess = "      💀 进程已终止。重试删除...";
        KillFail = "      ❌ 无法终止进程。";
        StillFailed = "      ❌ 依然失败。请手动删除。";
        Analyzing = "   🔍 正在分析 {0}...";
        AccessDenied = "   ❌ 拒绝访问";
        NoLargeItems = "   (未发现大于 50MB 的项目)";
        CannotInspectFile = "   ❌ 无法深入文件，只能深入文件夹。";
        SummaryTitle = "🏁 扫描结束。生成报告...";
        Complete = "🎉 协议完成 V11.1";
        FreedRun = "💾 本次清理: {0} MB";
        FreedTotal = "📊 累计清理: {0} MB";
        FollowUp = "🤖 后续建议:";
        FollowUpLow = "   清理空间较少。建议检查‘已安装应用’卸载大游戏。";
        FollowUpGood = "   清理完成！系统变轻了。";
        FinalPause = "✅ 全部完成。按回车键关闭窗口...";
    };
    EN = @{
        Title = "🛡️  Silas Protocol: C-Drive Purification V11.1 (Fixed)";
        SafetyCheck = "[Safety Check]";
        RestorePrompt = "❓ Create System Restore Point? [Y/N]";
        CreatingRestore = "Creating Restore Point...";
        RestoreDone = "✅ Restore Point Created.";
        RestoreFail = "❌ Failed: ";
        AppCheck = "[App Check]";
        CloseApp = "❓ Close {0} ({1})? [Y/N]";
        AppClosed = "💀 {0} Closed.";
        Checking = "🔍 Checking: {0}...";
        FoundMB = "   Found: {0} MB";
        SkippingSmall = "   Size too small. Skipping.";
        Warning = "⚠️  Consequence: {0}";
        DeletePrompt = "❓ Delete this? [Y/N]";
        Skipped = "⏭️  Skipped";
        AutoClean = "⚡ Auto-Cleaning...";
        Done = "✅ Done.";
        DevToolCheck = "🛠️  Checking Dev Tool: {0}...";
        DevToolFound = "   {0} found.";
        DevToolRun = "❓ Run {0} cleanup? [Y/N]";
        DevToolRunning = "⚡ Running {0} cleanup...";
        DevToolFailed = "❌ Failed.";
        DevToolNotInstalled = "   {0} not installed. Skipping.";
        OmniScanTitle = "🌍 Omni-Scan: All Large Folders";
        StartScan = "❓ Start Full Scan? [Y/N]";
        InitScan = "   Initializing Fast Scan (FSO)...";
        Scanning = "   Scanning {0} top-level folders...";
        NoLargeFolders = "   No folders larger than 500MB found.";
        FoundLargeFolders = "   Found {0} huge folders:";
        FolderInfo = "   📂 Folder: {0} ({1})";
        PathInfo = "      Path: {0}";
        TipInfo = "      Tip: {0}";
        ActionPrompt = "   ❓ Action? [D]elete / [I]nspect / [O]pen / [S]kip";
        Opened = "      📂 Opened in Explorer.";
        UnsafeWarning = "      ⚠️  WARNING: This folder is marked as UNSAFE!";
        ForceDelete = "      💀 FORCE DELETE? [YES/NO]";
        Deleted = "      🗑️ Deleted.";
        DeleteFailed = "      ❌ Failed. File locked.";
        KillPrompt = "      🔨 Process Locked! Kill app & Retry? [Y/N]";
        KillSuccess = "      💀 Process killed. Retrying...";
        KillFail = "      ❌ Could not kill process.";
        StillFailed = "      ❌ Still Failed. Delete manually.";
        Analyzing = "   🔍 Analyzing {0}...";
        AccessDenied = "   ❌ Access Denied";
        NoLargeItems = "   (No items > 50MB found)";
        CannotInspectFile = "   ❌ Cannot inspect a file.";
        SummaryTitle = "🏁 Scanning Finished. Generating Report...";
        Complete = "🎉 Protocol Complete V11.1";
        FreedRun = "💾 Freed this run: {0} MB";
        FreedTotal = "📊 Total Lifetime Freed: {0} MB";
        FollowUp = "🤖 Follow-Up:";
        FollowUpLow = "   Space freed is low. Check Installed Apps.";
        FollowUpGood = "   Great job! System is lighter.";
        FinalPause = "✅ All Done. Press Enter to close...";
    }
}

function T ($Key) {
    $dict = if ($global:IsCN) { $script:Strings.CN } else { $script:Strings.EN }
    if ($dict.ContainsKey($Key)) { return $dict[$Key] }
    return "[$Key]"
}

function T-F ($Key, $FormatArgs) {
    $fmt = T $Key
    return $fmt -f $FormatArgs
}

# 4. Architecture & Config
$scriptPath = $PSScriptRoot
$configPath = "$scriptPath\..\config\settings.json"
$historyPath = "$scriptPath\..\data\history.json"

if (Test-Path $configPath) { try { $config = Get-Content $configPath -Raw | ConvertFrom-Json } catch {} }
if (-not $config) { $config = @{ system_restore = @{ enabled = $true }; logging = @{ enabled = $true; path = "../../../../logs" } } }

if (Test-Path $historyPath) { try { $history = Get-Content $historyPath -Raw | ConvertFrom-Json } catch {} }
if (-not $history) { $history = @{ last_run = $null; total_freed_mb = 0; run_count = 0; run_logs = @() } }
if (-not $history.run_logs) { $history | Add-Member -MemberType NoteProperty -Name "run_logs" -Value @() -Force }

# Ensure Directories Exist
if (-not (Test-Path (Split-Path $configPath))) { New-Item -ItemType Directory -Path (Split-Path $configPath) -Force | Out-Null }
if (-not (Test-Path (Split-Path $historyPath))) { New-Item -ItemType Directory -Path (Split-Path $historyPath) -Force | Out-Null }

$ErrorActionPreference = "SilentlyContinue"
if ($config.logging.enabled) {
    $logDir = "$scriptPath\..\..\..\..\logs" 
    if ($config.logging.path) { $logDir = "$scriptPath\$($config.logging.path)" }
    if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir -Force | Out-Null }
    $logPath = "$logDir\cleanup_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
    Start-Transcript -Path $logPath -Append | Out-Null
}

# Removed second Clear-Host to keep Language Selection visible
Write-Host ""
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host (T "Title") -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host ""

# 5. System Restore
if ($config.system_restore.enabled) {
    Write-Host (T "SafetyCheck") -ForegroundColor Magenta
    Start-Sleep -Milliseconds 200
    $restore = Read-Host (T "RestorePrompt")
    if ($restore -eq 'Y' -or $restore -eq 'y') {
        Write-Host (T "CreatingRestore") -ForegroundColor Yellow
        try {
            Checkpoint-Computer -Description "SilasCleanup" -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
            Write-Host (T "RestoreDone") -ForegroundColor Green
        } catch {
            Write-Host (T "RestoreFail")$_ -ForegroundColor Red
        }
    }
    Write-Host ""
}

# 6. App Terminator
function Kill-App ($ProcessName, $AppNameCN) {
    $nameShow = $ProcessName
    if ($global:IsCN) { $nameShow = $AppNameCN }
    
    if (Get-Process $ProcessName -ErrorAction SilentlyContinue) {
        Start-Sleep -Milliseconds 200
        $kill = Read-Host (T-F "CloseApp" @($ProcessName, $nameShow))
        if ($kill -eq 'Y' -or $kill -eq 'y') {
            Stop-Process -Name $ProcessName -Force
            Write-Host (T-F "AppClosed" $ProcessName) -ForegroundColor Red
        }
    }
}
Write-Host (T "AppCheck") -ForegroundColor Magenta
Kill-App "chrome" "谷歌浏览器"
Kill-App "msedge" "Edge 浏览器"
Kill-App "WeChat" "微信"
Kill-App "Code" "VS Code"
Write-Host ""

# 7. Core Cleaning Function
$global:totalFreed = 0

function Clean-Target {
    param ($Path, $NameEN, $NameCN, $WarningCN, $WarningEN, $Interactive)
    
    $nameShow = if ($global:IsCN) { $NameCN } else { $NameEN }
    $warnShow = if ($global:IsCN) { $WarningCN } else { $WarningEN }
    
    Write-Host "------------------------------------------------" -ForegroundColor DarkGray
    Write-Host (T-F "Checking" $nameShow) -ForegroundColor White

    if (-not (Test-Path $Path)) { return }

    $size = (Get-ChildItem $Path -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    $sizeMB = "{0:N2}" -f ($size / 1MB)
    Write-Host (T-F "FoundMB" $sizeMB) -ForegroundColor Cyan
    
    if ($size -lt 1024) { 
        Write-Host (T "SkippingSmall") -ForegroundColor DarkGray
        return
    }

    if ($warnShow) {
        Write-Host (T-F "Warning" $warnShow) -ForegroundColor Yellow
    }

    if ($Interactive) {
        Start-Sleep -Milliseconds 200
        $userChoice = Read-Host (T "DeletePrompt")
        if ($userChoice -ne "Y" -and $userChoice -ne "y") {
            Write-Host (T "Skipped") -ForegroundColor Yellow
            return
        }
    } else {
        Write-Host (T "AutoClean") -ForegroundColor Green
    }

    Get-ChildItem -Path $Path -Recurse -Force -ErrorAction SilentlyContinue | ForEach-Object {
        try {
            $len = $_.Length
            Remove-Item $_.FullName -Recurse -Force -Confirm:$false -ErrorAction Stop
            $global:totalFreed += $len
        } catch { }
    }
    Write-Host (T "Done") -ForegroundColor Green
}

# 8. Dev Tools Cleaning
function Clean-DevTool {
    param ($Command, $Args, $NameEN, $NameCN, $WarningCN, $WarningEN)
    
    $nameShow = if ($global:IsCN) { $NameCN } else { $NameEN }
    $warnShow = if ($global:IsCN) { $WarningCN } else { $WarningEN }

    Write-Host "------------------------------------------------" -ForegroundColor DarkGray
    Write-Host (T-F "DevToolCheck" $nameShow) -ForegroundColor White
    
    if (Get-Command $Command -ErrorAction SilentlyContinue) {
        Write-Host (T-F "DevToolFound" $nameShow) -ForegroundColor Cyan
        Write-Host (T-F "Warning" $warnShow) -ForegroundColor Yellow
        Start-Sleep -Milliseconds 200
        $userChoice = Read-Host (T-F "DevToolRun" $Command)
        if ($userChoice -eq 'Y' -or $userChoice -eq 'y') {
            Write-Host (T-F "DevToolRunning" $nameShow) -ForegroundColor Green
            try {
                Start-Process $Command -ArgumentList $Args -NoNewWindow -Wait
                Write-Host (T "Done") -ForegroundColor Green
            } catch {
                Write-Host (T "DevToolFailed") -ForegroundColor Red
            }
        } else {
            Write-Host (T "Skipped") -ForegroundColor Yellow
        }
    } else {
        Write-Host (T-F "DevToolNotInstalled" $nameShow) -ForegroundColor DarkGray
    }
}

# --- Helper: Get Advice (Localized & Expanded) ---
function Get-Advice ($Name, $Path) {
    $advice = "Unknown Content (Google it!)"
    if ($global:IsCN) { $advice = "未知内容 (建议搜索)" }
    $color = "White"
    $safe = "UNKNOWN"

    # Common Patterns
    $isCache = ($Name -match "Cache|Temp|Logs|CrashReports")
    $isData = ($Name -match "Data|Config|User|Profile|Backups")

    # --- Context-Aware Advice (Check Parent Path) ---
    if ($global:IsCN) {
        # 1. Feishu / Lark
        if ($Path -match "LarkShell|Feishu") {
            if ($Name -eq "aha") { return @{ Text = "飞书内部缓存 (小程序/网页缓存，占用巨大，可删)"; Color = "Yellow"; Safe = "MAYBE" } }
            if ($Name -eq "sdk_storage") { return @{ Text = "飞书 SDK 数据 (小程序数据，建议保留)"; Color = "Cyan"; Safe = "NO" } }
            if ($Name -eq "users") { return @{ Text = "飞书用户数据容器 (需深入)"; Color = "Cyan"; Safe = "NO" } }
            if ($Name -match "Service Worker") { return @{ Text = "Electron 缓存 (可删)"; Color = "Green"; Safe = "YES" } }
            if ($Name -match "1b6888789e2c3b8b7bfbc2c35392cfb2") { return @{ Text = "飞书用户 ID 目录 (需深入)"; Color = "Cyan"; Safe = "NO" } }
        }

        # 2. Trae
        if ($Path -match "Trae") {
            if ($Name -eq "User") { return @{ Text = "Trae 用户配置 (历史记录/设置，勿删)"; Color = "Red"; Safe = "NO" } }
            if ($Name -eq "ModularData") { return @{ Text = "Trae AI 数据 (智能体记忆，建议保留)"; Color = "Cyan"; Safe = "NO" } }
            if ($Name -eq "Partitions") { return @{ Text = "Trae 视图缓存 (WebView 缓存，可删)"; Color = "Green"; Safe = "YES" } }
        }

        # 3. WeChat / Tencent
        if ($Path -match "Tencent|WeChat") {
            if ($Name -match "Msg|Data") { return @{ Text = "聊天记录核心 (严禁删除)"; Color = "Red"; Safe = "NO" } }
            if ($Name -match "Image|Video|Cache") { return @{ Text = "微信缓存 (图片/视频，可删但会过期)"; Color = "Yellow"; Safe = "MAYBE" } }
        }
        
        # 4. JetBrains
        if ($Path -match "JetBrains") {
             if ($Name -match "IntelliJ|PyCharm|WebStorm|GoLand") { return @{ Text = "IDE 缓存/设置 (建议保留)"; Color = "Cyan"; Safe = "NO" } }
        }
    }

    # --- Standard Name-Based Advice ---
    if ($global:IsCN) {
        # --- System & Drivers ---
        if ($Name -match "Windows.old") { $advice = "旧系统备份 (可删)"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "^\$") { $advice = "系统隐藏目录 (勿删)"; $color = "Red"; $safe="NO" }
        elseif ($Name -match "System Volume Information") { $advice = "系统还原点 (勿删)"; $color = "Red"; $safe="NO" }
        elseif ($Name -match "Recovery") { $advice = "Windows 恢复环境 (系统救命稻草，勿删)"; $color = "Red"; $safe="NO" }
        elseif ($Name -match "Config.Msi") { $advice = "安装程序缓存 (删了无法卸载软件，勿删)"; $color = "Red"; $safe="NO" }
        elseif ($Name -match "NVIDIA|Intel|AMD|Realtek") { $advice = "硬件驱动/缓存"; $color = "Yellow"; $safe="MAYBE" }
        elseif ($Name -match "Microsoft") { $advice = "微软应用数据 (勿删)"; $color = "Red"; $safe="NO" }
        
        # --- Social & Media ---
        elseif ($Name -match "Tencent|WeChat") { $advice = "腾讯/微信数据 (包含聊天记录，建议保留，只清缓存)"; $color = "Cyan"; $safe="NO" }
        elseif ($Name -match "CloudMusic") { $advice = "网易云音乐缓存 (听过的歌的缓存，可安全删除)"; $color = "Cyan"; $safe="MAYBE" }
        elseif ($Name -match "Apple Computer") { $advice = "iTunes 备份 (iPhone 整机备份，通常占用几十G，确认不需要再删)"; $color = "Yellow"; $safe="MAYBE" }
        elseif ($Name -match "Spotify|Netflix") { $advice = "流媒体缓存 (离线下载的内容，可删)"; $color = "Green"; $safe="YES" }
        
        # --- Productivity ---
        elseif ($Name -match "Adobe") { $advice = "Adobe 软件配置 (删了需重新设置工作区)"; $color = "Cyan"; $safe="NO" }
        elseif ($Name -match "Office|Outlook") { $advice = "Office 数据 (邮件存档/模板，勿删)"; $color = "Red"; $safe="NO" }
        elseif ($Name -match "Lark|Feishu|LarkShell") { 
            if ($Name -eq "aha") { $advice = "飞书内部缓存 (通常是小程序/网页缓存，占用巨大，可删)"; $color = "Yellow"; $safe="MAYBE" }
            elseif ($Name -eq "sdk_storage") { $advice = "飞书 SDK 数据 (小程序数据，建议保留)"; $color = "Cyan"; $safe="NO" }
            else { $advice = "飞书数据 (聊天记录，勿删)"; $color = "Cyan"; $safe="NO" }
        }
        elseif ($Name -match "DingTalk") { $advice = "钉钉数据 (聊天记录，勿删)"; $color = "Cyan"; $safe="NO" }
        
        # --- Development ---
        elseif ($Name -match "Code|Visual Studio") { $advice = "VSCode/VS 全局配置 (快捷键/设置，建议保留)"; $color = "Yellow"; $safe="MAYBE" }
        elseif ($Name -match "JetBrains") { $advice = "IDE 索引/缓存 (删了打开项目会变慢，需重建索引)"; $color = "Yellow"; $safe="MAYBE" }
        elseif ($Name -match "pip|npm|yarn|gradle|.m2|.nuget|.docker") { $advice = "开发包缓存 (删了下次 build 会重新下载，安全可删)"; $color = "Green"; $safe="YES" }
        elseif ($Name -match ".dartServer|.pub-cache|flutter") { $advice = "Dart/Flutter 编译缓存 (可删，下次编译会变慢)"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "go-build|gocache") { $advice = "Go 语言构建缓存 (可删)"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "Electron") { $advice = "Electron 应用缓存"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "Unity") { $advice = "Unity 编辑器缓存"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "uv") { $advice = "Python uv 缓存 (可删)"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "Trae") { 
            if ($Name -eq "User") { $advice = "Trae 用户配置 (历史记录/设置，勿删)"; $color = "Red"; $safe="NO" }
            elseif ($Name -eq "ModularData") { $advice = "Trae AI 数据 (智能体记忆，建议保留)"; $color = "Cyan"; $safe="NO" }
            elseif ($Name -eq "Partitions") { $advice = "Trae 视图缓存 (WebView 缓存，可删)"; $color = "Green"; $safe="YES" }
            else { $advice = "Trae 编辑器数据"; $color = "Yellow"; $safe="MAYBE" }
        }
        
        # --- Browsers ---
        elseif ($Name -match "Google|Chrome|Edge|Mozilla|Firefox") { 
            if ($isCache) { $advice = "浏览器缓存 (可删)"; $color = "Green"; $safe="YES" }
            else { $advice = "浏览器用户数据 (书签/密码)"; $color = "Red"; $safe="NO" }
        }
        
        # --- General ---
        elseif ($Name -match "Temp") { $advice = "临时文件 (可删)"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "Packages") { $advice = "Win 应用商店数据 (勿删)"; $color = "Red"; $safe="NO" }
        elseif ($Path -match "Program Files") { $advice = "已安装软件 (建议卸载)"; $color = "Red"; $safe="NO" }
        elseif ($Name -match "Downloads") { $advice = "下载文件夹 (建议手动整理)"; $color = "Yellow"; $safe="MAYBE" }
        
        # --- Generic Heuristics (Last Resort) ---
        elseif ($Name -match "Cache|Temp|Logs") { $advice = "通用缓存/日志 (通常可删)"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "Backup|Sync") { $advice = "备份文件 (确认后可删)"; $color = "Yellow"; $safe="MAYBE" }
        elseif ($Name -match "Partitions|blob_storage|Service Worker") { $advice = "Electron 应用缓存 (通常可删)"; $color = "Green"; $safe="YES" }
        
    } else {
        # EN Advice (Simplified mirroring)
        if ($Name -match "Windows.old") { $advice = "Old Windows Backup (Safe)"; $color = "Green"; $safe="YES" }
        elseif ($Name -match "^\$") { $advice = "Hidden System Folder (DANGER)"; $color = "Red"; $safe="NO" }
        elseif ($Name -match "Tencent|WeChat") { $advice = "WeChat Data (Chat History!)"; $color = "Cyan"; $safe="NO" }
        elseif ($Name -match "Apple Computer") { $advice = "iTunes Backups"; $color = "Yellow"; $safe="MAYBE" }
        elseif ($Name -match "pip|npm|yarn|gradle|.m2") { $advice = "Dev Cache (Safe)"; $color = "Green"; $safe="YES" }
        elseif ($Path -match "Program Files") { $advice = "Installed App (Uninstall)"; $color = "Red"; $safe="NO" }
        # ... (Covering others generically)
        if ($isCache) { $advice = "App Cache (Safe)"; $color = "Green"; $safe="YES" }
    }
    
    return @{ Text = $advice; Color = $color; Safe = $safe }
}

# --- Helper: Smart App Cleaner (Surgical Strike) ---
function Clean-AppCache ($AppRoot, $AppCN, $AppEN) {
    if (-not (Test-Path $AppRoot)) { return }
    
    $appName = $AppEN
    if ($global:IsCN) { $appName = $AppCN }
    
    Write-Host "------------------------------------------------" -ForegroundColor DarkGray
    Write-Host (T-F "Checking" $appName) -ForegroundColor White
    
    # 1. Calculate Total Size
    $size = (Get-ChildItem $AppRoot -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    $sizeMB = "{0:N2}" -f ($size / 1MB)
    Write-Host (T-F "FoundMB" $sizeMB) -ForegroundColor Cyan
    
    # 2. Identify Cache Folders
    $cacheTargets = @("Cache", "Code Cache", "GPUCache", "Image", "Video", "Temp", "logs")
    $foundCaches = @()
    
    Get-ChildItem $AppRoot -Directory -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
        if ($_.Name -in $cacheTargets) {
            $foundCaches += $_
        }
    }
    
    if ($foundCaches.Count -eq 0) {
        Write-Host "   (No cache folders found. Skipping user data.)" -ForegroundColor DarkGray
        return
    }
    
    # 3. Ask User
    $cacheSize = ($foundCaches | Get-ChildItem -Recurse -Force | Measure-Object -Property Length -Sum).Sum
    $cacheMB = "{0:N2}" -f ($cacheSize / 1MB)
    
    Write-Host "   🎯 Found Caches: $cacheMB MB" -ForegroundColor Yellow
    foreach ($c in $foundCaches) { Write-Host "      - $($c.FullName)" -ForegroundColor Gray }
    
    Start-Sleep -Milliseconds 200
    $p = "❓ Clean ONLY cache? (Data preserved) [Y/N]"
    if ($global:IsCN) { $p = "❓ 仅清理缓存? (保留聊天记录/数据) [Y/N]" }
    
    $conf = Read-Host $p
    if ($conf -eq "Y" -or $conf -eq "y") {
        foreach ($c in $foundCaches) {
            try {
                Remove-Item $c.FullName -Recurse -Force -ErrorAction Stop
                Write-Host "      ✅ Deleted: $($c.Name)" -ForegroundColor Green
                $global:totalFreed += ($c.Size) # Size logic approximation
            } catch {
                Write-Host "      ❌ Failed: $($c.Name)" -ForegroundColor Red
            }
        }
    } else {
        Write-Host (T "Skipped") -ForegroundColor Yellow
    }
}

# --- Helper: Try Delete with Smart Kill ---
function Try-Delete ($Path, $Name) {
    try {
        Remove-Item $Path -Recurse -Force -ErrorAction Stop
        Write-Host (T "Deleted") -ForegroundColor Red
        return $true
    } catch {
        Write-Host (T "DeleteFailed") -ForegroundColor Red
        
        # SMART KILL LOGIC: Find processes holding files in this folder
        Start-Sleep -Milliseconds 200
        $retry = Read-Host (T "KillPrompt")
        if ($retry -eq 'Y' -or $retry -eq 'y') {
            
            # 1. Kill by Folder Path (Power move)
            $procs = Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Path -like "$Path*" -or $_.Path -like "*$Name*" }
            if ($procs) {
                $procs | Stop-Process -Force -ErrorAction SilentlyContinue
                Write-Host (T "KillSuccess") -ForegroundColor Red
            } else {
                Write-Host (T "KillFail") -ForegroundColor Red
            }

            # 2. Retry Delete
            Start-Sleep -Milliseconds 500
            try {
                Remove-Item $Path -Recurse -Force -ErrorAction Stop
                Write-Host (T "Deleted") -ForegroundColor Red
                return $true
            } catch {
                Write-Host (T "StillFailed") -ForegroundColor Red
                return $false
            }
        }
        return $false
    }
}

# --- Recursive Inspection ---
function Inspect-Folder ($FolderPath, $Level) {
    $indent = "   " * $Level
    Write-Host "$indent$(T-F 'Analyzing' $FolderPath)" -ForegroundColor Yellow
    
    $fso = New-Object -ComObject Scripting.FileSystemObject
    $subItems = @()
    
    try {
        $dir = $fso.GetFolder($FolderPath)
        foreach ($sub in $dir.SubFolders) {
            if ($sub.Size -gt 50MB) { $subItems += [PSCustomObject]@{ Name = $sub.Name; Path = $sub.Path; Size = $sub.Size; Type = "Folder" } }
        }
        foreach ($file in $dir.Files) {
            if ($file.Size -gt 50MB) { $subItems += [PSCustomObject]@{ Name = $file.Name; Path = $file.Path; Size = $file.Size; Type = "File" } }
        }
    } catch {
        Write-Host "$indent$(T 'AccessDenied')" -ForegroundColor Red
        return
    }

    $sorted = $subItems | Sort-Object Size -Descending | Select-Object -First 15
    if (-not $sorted) { Write-Host "$indent$(T 'NoLargeItems')" -ForegroundColor Gray; return }

    foreach ($item in $sorted) {
        $gb = "{0:N2} MB" -f ($item.Size / 1MB)
        if ($item.Size -gt 1GB) { $gb = "{0:N2} GB" -f ($item.Size / 1GB) }
        
        $info = Get-Advice $item.Name $item.Path
        
        Write-Host "$indent----------------"
        Write-Host "$indent📦 $($item.Type): $($item.Name) ($gb)" -ForegroundColor $info.Color
        Write-Host "$indent   Tip: $($info.Text)" -ForegroundColor Gray
        
        while ($true) {
            Start-Sleep -Milliseconds 200
            $prompt = "$indent" + (T "ActionPrompt")
            $act = Read-Host $prompt
            
            if ($act -eq 'S' -or $act -eq 's' -or $act -eq '') { break }
            if ($act -eq 'O' -or $act -eq 'o') { Invoke-Item $item.Path; break }
            if ($act -eq 'I' -or $act -eq 'i') {
                if ($item.Type -eq "Folder") { Inspect-Folder $item.Path ($Level + 1); break }
                else { Write-Host "$indent$(T 'CannotInspectFile')" -ForegroundColor Red }
            }
            if ($act -eq 'D' -or $act -eq 'd') {
                if ($info.Safe -eq "NO") {
                    Write-Host "$indent$(T 'UnsafeWarning')" -ForegroundColor Red
                    $conf = Read-Host "$indent$(T 'ForceDelete')"
                    if ($conf -eq "YES") { Try-Delete $item.Path $item.Name; break }
                } else {
                    Try-Delete $item.Path $item.Name; break
                }
            }
        }
    }
}

# 9. Omni-Scan Entry Point
function Scan-OmniFolders {
    Write-Host "------------------------------------------------" -ForegroundColor DarkGray
    Write-Host (T "OmniScanTitle") -ForegroundColor White
    
    Start-Sleep -Milliseconds 200
    $scan = Read-Host (T "StartScan")
    if ($scan -ne 'Y' -and $scan -ne 'y') { return }

    Write-Host (T "InitScan") -ForegroundColor Yellow
    $fso = New-Object -ComObject Scripting.FileSystemObject
    
    $foldersToScan = @()
    try { Get-ChildItem "C:\" -Directory -Force -ErrorAction SilentlyContinue | ForEach { $foldersToScan += $_.FullName } } catch {}
    if (Test-Path "$env:LOCALAPPDATA") { Get-ChildItem "$env:LOCALAPPDATA" -Directory -Force -ErrorAction SilentlyContinue | ForEach { $foldersToScan += $_.FullName } }
    if (Test-Path "$env:APPDATA") { Get-ChildItem "$env:APPDATA" -Directory -Force -ErrorAction SilentlyContinue | ForEach { $foldersToScan += $_.FullName } }
    if (Test-Path "C:\ProgramData") { Get-ChildItem "C:\ProgramData" -Directory -Force -ErrorAction SilentlyContinue | ForEach { $foldersToScan += $_.FullName } }

    $report = @()
    $total = $foldersToScan.Count
    $current = 0
    
    Write-Host (T-F "Scanning" $total) -ForegroundColor DarkGray
    foreach ($path in $foldersToScan) {
        $current++
        if ($current % 10 -eq 0) { Write-Host -NoNewline "." }
        try {
            $size = $fso.GetFolder($path).Size
            if ($size -gt 500MB) {
                $report += [PSCustomObject]@{ Name = (Split-Path $path -Leaf); Path = $path; Size = $size }
            }
        } catch {}
    }
    Write-Host ""
    
    $topFolders = $report | Sort-Object Size -Descending | Select-Object -First 25
    
    if (-not $topFolders) { Write-Host (T "NoLargeFolders") -ForegroundColor Green; return }

    Write-Host (T-F "FoundLargeFolders" $topFolders.Count) -ForegroundColor Cyan
    
    foreach ($f in $topFolders) {
        $gb = "{0:N2} GB" -f ($f.Size / 1GB)
        $info = Get-Advice $f.Name $f.Path
        
        # Safety Lock for System Roots
        $isProtected = $false
        if ($f.Path -match "^C:\\(Windows|Program Files|Program Files \(x86\)|Users|ProgramData)$") {
            $isProtected = $true
            $info.Text = "系统/软件根目录 (不可整删，请深入检查)"
        }

        Write-Host "   ----------------"
        Write-Host (T-F "FolderInfo" @($f.Name, $gb)) -ForegroundColor $info.Color
        Write-Host (T-F "PathInfo" $f.Path) -ForegroundColor DarkGray
        Write-Host (T-F "TipInfo" $info.Text) -ForegroundColor $info.Color
        
        while ($true) {
            Start-Sleep -Milliseconds 200
            
            if ($isProtected) {
                $prompt = "   ❓ 操作? [I]深入检查 / [O]打开 / [S]跳过 (系统保护)"
            } else {
                $prompt = "   " + (T "ActionPrompt")
            }
            
            $action = Read-Host $prompt
            
            if ($action -eq 'S' -or $action -eq 's' -or $action -eq '') { break }
            if ($action -eq 'O' -or $action -eq 'o') { Invoke-Item $f.Path; break }
            if ($action -eq 'I' -or $action -eq 'i') { Inspect-Folder $f.Path 1; break }
            
            if ($action -eq 'D' -or $action -eq 'd') {
                if ($isProtected) {
                    Write-Host "      ⛔ 系统根目录保护! 无法删除。请使用 [I] 深入检查子文件夹。" -ForegroundColor Red
                    continue
                }
                
                if ($info.Safe -eq "NO") {
                    Write-Host (T "UnsafeWarning") -ForegroundColor Red
                    $c = Read-Host (T "ForceDelete")
                    if ($c -eq "YES") { Try-Delete $f.Path $f.Name; break }
                } else {
                    Try-Delete $f.Path $f.Name; break
                }
            }
        }
    }
}

# --- Execution ---
Clean-Target -Path "$env:TEMP" -NameEN "User Temp" -NameCN "用户临时文件" -WarningCN "纯垃圾文件，安全。" -WarningEN "Safe to delete." -Interactive $false
Clean-Target -Path "C:\Windows\Temp" -NameEN "System Temp" -NameCN "系统临时文件" -WarningCN "系统安装残留，安全。" -WarningEN "Safe to delete." -Interactive $false
# ... (Skipping some minor system ones for brevity, but keeping Developer ones)

# Developer Tools
Clean-DevTool -Command "pip" -Args "cache purge" -NameEN "Python Pip Cache" -NameCN "Python包缓存" -WarningCN "清除下载的 Python 包缓存。" -WarningEN "Clears pip cache."
Clean-DevTool -Command "npm" -Args "cache clean --force" -NameEN "Node.js NPM Cache" -NameCN "Node.js包缓存" -WarningCN "清除 npm 缓存。" -WarningEN "Clears npm cache."

# Smart App Cleaning (Surgical)
Clean-AppCache "$env:APPDATA\Tencent\WeChat" "微信 (WeChat)" "WeChat"
Clean-AppCache "$env:LOCALAPPDATA\Netease\CloudMusic" "网易云音乐" "NetEase CloudMusic"
Clean-AppCache "$env:APPDATA\DingTalk" "钉钉" "DingTalk"

# --- Dotfiles & Public Scan ---
function Get-FolderSize ($Path) {
    try {
        $fso = New-Object -ComObject Scripting.FileSystemObject
        if ($fso.FolderExists($Path)) {
            return $fso.GetFolder($Path).Size
        }
    } catch { return 0 }
    return 0
}

function Scan-DotFiles {
    Write-Host "------------------------------------------------" -ForegroundColor DarkGray
    Write-Host (T-F "Checking" "Dotfiles") -ForegroundColor White
    
    $userRoot = "$env:USERPROFILE"
    $targets = @(".android", ".claude", ".lingma", ".vscode", ".cursor", ".ssh", ".npmrc", ".gitconfig")
    
    foreach ($t in $targets) {
        $p = "$userRoot\$t"
        if (Test-Path $p) {
            # Use FSO for speed
            $size = Get-FolderSize $p
            
            $sizeMB = "{0:N2} MB" -f ($size / 1MB)
            if ($size -gt 1GB) { $sizeMB = "{0:N2} GB" -f ($size / 1GB) }
            
            $advice = "Config File"
            if ($global:IsCN) {
                if ($t -eq ".android") { $advice = "Android 模拟器镜像 (占用极大，若不开发安卓可安全删除)" }
                elseif ($t -eq ".claude") { $advice = "Claude CLI 缓存/日志 (可删，但不建议)" }
                elseif ($t -eq ".lingma") { $advice = "通义灵码配置 (保留以维持插件设置)" }
                elseif ($t -eq ".vscode") { $advice = "VSCode 插件库 (删了需重新下载所有插件)" }
                elseif ($t -eq ".ssh") { $advice = "🔑 SSH 身份密钥 (绝对禁止删除！删了无法连接 GitHub/服务器)" }
                elseif ($t -eq ".cursor") { $advice = "Cursor 编辑器配置" }
                elseif ($t -eq ".npmrc") { $advice = "NPM 配置文件" }
                elseif ($t -eq ".gitconfig") { $advice = "Git 配置文件" }
            } else {
                if ($t -eq ".android") { $advice = "Android AVD/ADB (Huge size, delete if not needed)" }
                elseif ($t -eq ".claude") { $advice = "Claude CLI Config/Logs" }
                elseif ($t -eq ".lingma") { $advice = "Tongyi Lingma Config" }
                elseif ($t -eq ".vscode") { $advice = "VSCode Extensions (Will redownload if deleted)" }
                elseif ($t -eq ".ssh") { $advice = "🔑 SSH Keys (DO NOT DELETE! Identity Lost!)" }
                elseif ($t -eq ".cursor") { $advice = "Cursor Config" }
                elseif ($t -eq ".npmrc") { $advice = "NPM Config" }
                elseif ($t -eq ".gitconfig") { $advice = "Git Config" }
            }
            
            Write-Host "   📂 $t ($sizeMB) - $advice" -ForegroundColor Yellow
            
            # Interactive Cleaning (Skip sensitive files)
            if ($t -notin @(".ssh", ".gitconfig", ".npmrc")) {
                Start-Sleep -Milliseconds 200
                $p = "❓ Clean $t? [Y/N]"
                if ($global:IsCN) { $p = "❓ 清理 $t? [Y/N]" }
                
                $conf = Read-Host $p
                if ($conf -eq "Y" -or $conf -eq "y") {
                    try {
                        Remove-Item $p -Recurse -Force -ErrorAction Stop
                        Write-Host "      ✅ Deleted." -ForegroundColor Green
                        $global:totalFreed += $size
                    } catch {
                        Write-Host "      ❌ Failed." -ForegroundColor Red
                    }
                } else {
                    Write-Host (T "Skipped") -ForegroundColor DarkGray
                }
            }
        }
    }
}

function Scan-PublicProfile {
    Write-Host "------------------------------------------------" -ForegroundColor DarkGray
    Write-Host (T-F "Checking" "Public User") -ForegroundColor White
    
    $pub = "C:\Users\Public"
    $size = (Get-ChildItem $pub -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    $sizeMB = "{0:N2} MB" -f ($size / 1MB)
    
    Write-Host "   📂 C:\Users\Public ($sizeMB)" -ForegroundColor Cyan
    Get-ChildItem $pub -Force | Where-Object { $_.Name -notin @("Desktop", "Documents", "Downloads", "Music", "Pictures", "Videos") } | ForEach-Object {
         Write-Host "      ❓ Found: $($_.Name)" -ForegroundColor Red
    }
}

Scan-DotFiles
Scan-PublicProfile

# Developer Folders
Clean-Target -Path "$env:USERPROFILE\.gradle\caches" -NameEN "Gradle Caches" -NameCN "Gradle 构建缓存" -WarningCN "清除后首次 Build 会变慢。" -WarningEN "Rebuild will be slow." -Interactive $true
Clean-Target -Path "$env:USERPROFILE\.trae" -NameEN "Trae Config" -NameCN "Trae 配置/日志" -WarningCN "可能丢失 Trae 的聊天记录或配置。" -WarningEN "May lose Trae config/history." -Interactive $true

# Omni Scan
Scan-OmniFolders

# Summary
Write-Host "------------------------------------------------" -ForegroundColor DarkGray
Write-Host (T "SummaryTitle") -ForegroundColor Gray

$freedMBVal = ($global:totalFreed / 1MB)
$freedMBStr = "{0:N2}" -f $freedMBVal

# Update History
$history.last_run = Get-Date
$history.total_freed_mb = [double]$history.total_freed_mb + $freedMBVal
$history.run_count = [int]$history.run_count + 1

# Add Run Log (Keep last 5)
$newLog = @{
    Date = (Get-Date).ToString("yyyy-MM-dd HH:mm:ss")
    FreedMB = $freedMBVal
    Mode = if ($global:IsCN) { "CN" } else { "EN" }
}
$history.run_logs += $newLog
if ($history.run_logs.Count -gt 5) { $history.run_logs = $history.run_logs | Select-Object -Last 5 }

try { $history | ConvertTo-Json -Depth 5 | Set-Content $historyPath } catch {}

Write-Host ""
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host (T "Complete") -ForegroundColor Green
Write-Host (T-F "FreedRun" $freedMBStr) -ForegroundColor Yellow
Write-Host (T-F "FreedTotal" ("{0:N2}" -f $history.total_freed_mb)) -ForegroundColor Yellow
Write-Host "========================================================" -ForegroundColor Cyan
Write-Host ""

Write-Host (T "FollowUp") -ForegroundColor Magenta
if ($freedMBVal -lt 100) { Write-Host (T "FollowUpLow") -ForegroundColor Gray }
else { Write-Host (T "FollowUpGood") -ForegroundColor Gray }
Write-Host ""

Stop-Transcript
$null = Read-Host (T "FinalPause")
