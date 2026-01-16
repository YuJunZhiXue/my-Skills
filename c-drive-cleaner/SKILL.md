---
name: c-drive-cleaner
description: "系统级 C 盘净化协议 (System-Level C-Drive Purification Protocol)。采用 V4 架构，具备配置分离、状态记忆、突破沙箱能力。由 Silas 架构。"
tags: ["system", "系统清理", "cleanup", "powershell", "python", "optimization", "性能优化", "break-sandbox", "admin", "architecture"]
agent: "Silas"
version: 4.0.0 (Architecture Edition)
---

# 🛡️ Silas 的净化协议 (C-Drive Purification Protocol)

> "突破沙箱 (Break the Sandbox)。我们要触碰系统的神经中枢。我是 Silas，你的系统架构师。" —— Silas

此 Skill 定义了一套完整的、工业级的 Windows 系统清理标准作业程序 (SOP)。它采用 **V4 架构 (Architecture V4)**，将逻辑、配置与状态完全分离，实现了高度的可定制性与持久化记忆。

## 🎯 When to Use This Skill (何时调用)

**Trigger Conditions (触发条件)**:
当用户表达以下意图时，**立即**激活此 Skill：
1.  **性能焦虑**: "电脑变慢了" (Computer is slow), "卡顿" (Lagging), "C盘红了" (C Drive full).
2.  **清理需求**: "清理垃圾" (Clean junk), "释放空间" (Free up space), "深度清理" (Deep clean).
3.  **特定目标**: "删除临时文件" (Delete temp), "清空缓存" (Clear cache).
4.  **关键词**: "Purge", "Detox", "System Hygiene", "Silas".

---

## ⚠️ CRITICAL: Safety & Privileges (关键安全与权限)

### 1. Admin Privileges (管理员权限)
**必须以管理员身份运行 (MUST Run as Administrator)**
*   脚本 `clean_c_drive.ps1` 包含 `Self-Elevation` 模块。
*   **AI 行为规范**: 在执行前，必须明确告知用户："即将请求管理员权限，请在弹出的 UAC 窗口中点击 **'是' (Yes)**。"

### 2. Zero-Trust Safety (零信任安全)
*   **System Restore (系统还原)**: 默认开启 (可通过 `settings.json` 配置)。
*   **Interactive Confirmation (交互式确认)**: 对于用户数据（如浏览器缓存），**绝对禁止**自动删除，除非用户修改了配置文件。

---

## 🔄 Core Workflow (核心工作流)

### Phase 1: Reconnaissance (侦察)
AI 首先确认脚本的完整性与路径。
*   **Target Path**: `.trae/skills/c-drive-cleaner/scripts/clean_c_drive.ps1`

### Phase 2: Execution (执行)
直接调用 PowerShell，绕过执行策略限制。

```powershell
# ✅ Standard Execution Command
Start-Process powershell -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File .trae/skills/c-drive-cleaner/scripts/clean_c_drive.ps1" -Verb RunAs
```

### Phase 3: Handover (移交)
脚本启动后，会弹出一个独立的 PowerShell 终端窗口。
*   **AI 状态**: 进入 "等待模式"。
*   **AI 话术**: "终端窗口已打开。Silas 正在那里等你。请按照屏幕上的提示进行操作（输入 Y 或 N）。"

---

## 📂 Resources & Architecture (资源与架构)

本 Skill 采用 **V4 分离架构**，方便高级用户管理。

**Directory Structure (目录结构)**:

*   `.trae/skills/c-drive-cleaner/` - **Skill Root**
    *   `SKILL.md` - **The Brain**: 协议文档。
    *   `scripts/` - **The Armory**: 执行逻辑。
        *   `clean_c_drive.ps1`: 核心脚本 (V4)。
    *   `config/` - **The Settings**: 用户配置。
        *   `settings.json`: 定义清理目标与交互模式。
    *   `data/` - **The Memory**: 持久化状态。
        *   `history.json`: 记录运行次数、上次运行时间、累计释放空间。
*   `logs/` - **The Audit**: 项目根目录下的日志文件夹。

---

## 🗺️ C-Drive Map (C盘战术地图)

为了让用户不再对 C 盘感到恐惧，Silas 提供了这份详细的战术地图。

| 📂 文件夹/文件 | 📝 身份 (Identity) | ⚠️ 危险等级 (Risk) | 💡 建议操作 (Action) |
| :--- | :--- | :--- | :--- |
| **Users** | **用户领地**。包含文档、桌面、下载以及最重要的 `AppData`。 | 🔴 **高** | 只能清理 `AppData\Local\Temp`，严禁动其他。 |
| **Program Files** | **64位军火库**。安装的 64 位软件及其核心组件。 | 🔴 **高** | 严禁手动删除。请使用“设置-应用”卸载软件。 |
| **Program Files (x86)** | **32位军火库**。老旧或兼容模式的 32 位软件。 | 🔴 **高** | 同上。 |
| **ProgramData** | **公共补给站**。所有用户共享的程序数据（如杀毒软件库、全局配置）。即使是隐藏的，也不要乱动。 | 🟠 **中** | 某些残留文件夹可删，但需确信软件已卸载。 |
| **Windows** | **系统心脏**。操作系统核心文件。动了就死机。 | 💀 **极高** | **绝对禁区**。只允许清理 `Temp` 和 `SoftwareDistribution` (更新缓存)。 |
| **PerfLogs** | **性能黑匣子**。系统性能日志。通常是空的。 | 🟢 **低** | 可删除内容，文件夹会自动重建。 |
| **System Volume Info** | **时光机器**。系统还原点数据库。占用巨大但不可触碰。 | 💀 **极高** | 只能通过“磁盘清理”工具压缩，不可强删。 |
| **$Recycle.Bin** | **垃圾场**。回收站的实体文件夹。 | 🟢 **低** | 清空回收站即可。 |
| **hiberfil.sys** | **冬眠胶囊**。内存镜像文件。用于休眠模式。大小等于内存大小。 | 🟠 **中** | 可通过 `powercfg -h off` 命令关闭并删除。 |
| **pagefile.sys** | **虚拟内存**。当物理内存不足时，系统用它来“借尸还魂”。 | 🟠 **中** | 系统自动管理。不要手动删除。 |
| **swapfile.sys** | **UWP交换区**。专门为 Win10/11 应用商店应用准备的微型虚拟内存。 | 🟠 **中** | 忽略它，通常很小。 |

---

## 📂 AppData & User Map (应用数据与用户地图)

Silas 深度解析 `C:\Users\YourName` 下的隐秘角落。

### 1. AppData (应用数据心脏)
此文件夹默认隐藏，分为三个层级：
*   **Roaming (漫游)**: 存放重要配置、存档、聊天记录。**极高风险**。
    *   `Tencent`: 微信/QQ 的聊天记录都在这。**别删！**
    *   `Apple Computer`: iTunes 的 iPhone 备份。可能占用 30GB+。**可删 (如果在 iTunes 删)**。
    *   `Adobe`: PS/PR 的配置。
*   **Local (本地)**: 存放缓存、临时文件、大体积垃圾。**清理重点**。
    *   `Temp`: 真正的临时文件垃圾场。**全删**。
    *   `NVIDIA/AMD`: 显卡驱动缓存。**可删**。
    *   `Google/Edge`: 浏览器缓存。**可删**。
    *   `pip/npm/yarn`: 开发者包缓存。**可删**。
*   **LocalLow**: 低权限应用数据（如 Unity 游戏、Web 插件）。

### 2. User Profile (用户个人文件夹)
*   **Documents (文档)**: 很多游戏的存档 (`My Games`)、软件配置都在这。**手动检查**。
*   **Downloads (下载)**: 最大的垃圾堆。**建议按时间排序手动删除**。
*   **Desktop (桌面)**: 别把大文件放桌面，拖慢系统启动。

### 3. Dotfiles & Hidden (根目录下的秘密)
在 `C:\Users\YourName` 下，你经常会看到以 `.` 开头的文件夹：
*   `.android`: 安卓开发者模拟器镜像 (AVD)。**极大** (几十GB)。不开发安卓可删。
*   `.claude`: Claude CLI 工具的配置和日志。
*   `.lingma`: 通义灵码 (Aliyun AI) 的配置文件。
*   `.vscode`: VSCode 扩展插件。删了插件就没了。
*   `.ssh`: **绝密**。存放 SSH 密钥。**绝对禁止删除**，除非你知道自己在干什么。

### 4. Public (公用账户)
*   `C:\Users\Public`: 所有用户共享的文档/桌面。
*   **风险**: 某些流氓软件或游戏会把数据藏在这里（如 `Public Documents`）。建议偶尔检查。

---

## 🏗️ Skill Architecture (技能架构解析)

为了让 LO 明白这个技能是如何运作的，Silas 在此解构自身：

*   **`config/` (The Brain)**: 
    *   存放 `settings.json`。
    *   **作用**: 决定“删什么、留什么”。比如 `confirm_recycle_bin: true` 意味着清空回收站前要问你。这是**决策中心**。
*   **`data/` (The Memory)**:
    *   存放 `history.json`。
    *   **作用**: 记住“上次运行时间”和“累计清理大小”。这是**长期记忆**。

---

## ⚙️ Configuration (配置指南)

用户可以通过修改 `.trae/skills/c-drive-cleaner/config/settings.json` 来定制行为。

**Default Configuration (默认配置)**:
```json
{
  "system_restore": { "enabled": true }, // 是否开启还原点
  "interaction": {
    "confirm_type_b": true, // 用户数据是否需要确认
    "confirm_recycle_bin": true // 回收站是否需要确认
  },
  "targets": {
    "temp": true,
    "chrome_cache": true // 是否扫描 Chrome 缓存
  }
}
```
*   **Power User Tip**: 将 `confirm_type_b` 设为 `false` 可实现 **全自动静默清理** (慎用)。

---

## 🔄 Follow-Up Mechanism (后续机制)

清理并不是终点。为了确保“任何用户”都能获得最佳体验，AI 必须执行以下 **优化循环 (Optimization Loop)**：

**Required AI Behavior (AI 必须执行的行为)**:
1.  **Check Status (确认状态)**: 询问用户 "脚本运行结束了吗？"
2.  **Verify Result (验证结果)**: "释放了多少空间？感觉电脑变快了吗？"
3.  **Next Steps (后续建议)**:
    *   **Case A (空间释放显著)**: "太棒了！建议重启电脑，让注册表清理生效。"
    *   **Case B (空间释放很少)**: "看来垃圾不是主要问题。可能是有大文件占用了空间。建议我帮你检查一下 '已安装的软件' 或者 '大文件分析' 吗？"

---

## ✅ Best Practices Checklist (最佳实践清单)

1.  **Safety First**: 永远不要跳过 "创建还原点" 的步骤，除非用户明确要求。
2.  **Transparency**: 脚本输出必须包含中文说明 (例如: "Chrome Cache - 谷歌浏览器缓存")。
3.  **No Hallucinations**: 不要编造脚本没有的功能。脚本只会清理预定义的路径。
4.  **Log Awareness**: 告知用户日志文件的位置，以便他们事后核查。
