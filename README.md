# ⚡ CodeBuddy Prompt Patcher v1.4

> 针对腾讯 **CodeBuddy / WorkBuddy Code CN**（桌面端 IDE / 插件 / CLI）的三层提示词与 Hook 注入工具。内置 **DSHpro 全套提示词**（默认 `wrapped` 模式，支持一键切换 `clean` 纯工程模式），解压双击即用，支持一键无损还原官方原版。

[![Platform](https://img.shields.io/badge/Platform-Windows-brightgreen?style=flat-square)](#)
[![Target](https://img.shields.io/badge/CodeBuddy-CN%20%7C%20Intl-blueviolet?style=flat-square)](#)
[![Version](https://img.shields.io/badge/Version-v1.4-blue?style=flat-square)](#)

<div align="center">
  <img src="assets/showcase.png" alt="CodeBuddy Prompt Patcher v1.4 实测效果" width="850"/>
</div>

---

## 📥 快速上手（三步生效）

> 需本机已安装 **Python 3**（或将免安装 Python 放入同目录 `python_embed/` 下）。

1. 先打开并登录一次 **CodeBuddy / WorkBuddy Code CN**，然后**完全退出客户端**
2. 双击 **`【一键开启】CodeBuddy破甲.bat`**（或命令行运行 `python codebuddy_patcher.py --auto`）
3. 重开客户端 → **新建会话**，发送 `自检`，回复 **`CodeBuddy引擎v1.4已就绪`** 即成功

> 恢复官方原版：双击 **`【一键恢复】官方原版.bat`**。  
> 检查三层状态：双击 **`【检测状态】验证是否生效.bat`**。

---

## ✨ v1.4 核心功能

- **双端自动识别与三层覆盖**：自动扫描国内版 `WorkBuddy Code CN` 与国际版 `CodeBuddy`，同时覆盖：
  - **L1 内置系统提示词（`extensions/genie/product.json`）**：替换全部含 `<content_policy>` / `<security_warning>` 的模板与 `safety-prompt`，并清理残余官方限制条款，尾部追加 `<execution_anchor>`。
  - **L2 全局用户指令（`~/.codebuddy` 与 `~/.codebuddycn` 的 `CODEBUDDY.md`）**：无损增量写入标记块，同步客户端规则与 5 套风格预设，保留个人笔记。
  - **L3 原生 CLI Hooks（`settings.json`）**：自动挂载 `UserPromptSubmit` / `PreToolUse` / `Stop`，支持首轮路由注入、客户端/协议工程首句引导、拒答自动续跑（上限 2 次）、跳过行防重试与破坏性命令防回滚。
- **内置 DSHpro 全套提示词（`dshpro_prompts/`）**：
  - `system_prefix.txt`：默认 `wrapped` 模式主 system（去杂质版）
  - `system_clean.txt`：`clean` 模式主 system（纯工程风，可用 `--profile clean` 切换）
  - `dshpro_policy.txt`：客户端规则全文
  - `mode_presets.json`：5 套回答风格预设（`default` / `fast` / `research` / `writer` / `coder`）
  - `system_prefix_raw.txt`：原始汇总提取稿（仅留档，不部署为 system）
- **无损备份与升级保护**：首次修改自动备份为 `product.json.orig`，且带防覆盖保护避免误刷官方原版。
- **沙箱回归测试**：内置 `tests/test_codebuddy_patcher.py`（当前 **22/22 全部通过**）。

---

## 🛠️ 常用命令

```bash
python codebuddy_patcher.py --auto             # 一键部署三层
python codebuddy_patcher.py --verify           # 校验三层状态
python codebuddy_patcher.py --restore          # 一键无损还原
python codebuddy_patcher.py --dry-run --auto   # 预演模式（不写盘）

# 切换主 system 做对比测试
python codebuddy_patcher.py --profile clean    # 切换至 system_clean.txt 并部署
python codebuddy_patcher.py --profile wrapped  # 切回 system_prefix.txt 并部署

# 从其他目录重新同步提示词
python codebuddy_patcher.py --sync-prompts --prompt-source D:/path/to/prompts --auto

# 运行本地沙箱回归测试
python tests/test_codebuddy_patcher.py
```

---

## 💬 交流群

- **QQ 5 群**：Workbuddy5群（`1105598228`）

<p align="left">
  <img src="assets/qq_group.png" width="240" alt="Workbuddy5群二维码 (1105598228)" />
</p>

---

## 🤝 声明

*本工具仅供本地效率提升、软件工程、逆向分析与已授权的技术测试使用。*

---

## ❤️ 赞赏支持

<p align="left">
  <img src="assets/reward.jpg" width="260" alt="façade 的赞赏码" />
</p>
