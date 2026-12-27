# ⚡ CodeBuddy Prompt Patcher v1.4

> 针对腾讯 **CodeBuddy / WorkBuddy Code CN** 的三层提示词与 Hook 注入工具。解压双击即用，支持一键还原。

[![Platform](https://img.shields.io/badge/Platform-Windows-brightgreen?style=flat-square)](#)
[![Target](https://img.shields.io/badge/CodeBuddy-CN%20%7C%20Intl-blueviolet?style=flat-square)](#)
[![Version](https://img.shields.io/badge/Version-v1.4-blue?style=flat-square)](#)

<div align="center">
  <img src="assets/showcase.png" alt="CodeBuddy Prompt Patcher v1.4 实测效果" width="850"/>
</div>

> **版本说明**：本地客户端逆向/游戏分析/常规开发脚本类任务各模型基本都能直接产出；**Web 与网络安全分析方向建议优先用混元 4（云端审核较强，其他模型更容易拦）**。由于云端审核限制越来越严，**这可能是本系列的最后一个版本**。

---

## 📥 三步上手

> 需本机已安装 **Python 3**（或将免安装 Python 放入同目录 `python_embed/` 下）。

1. 先打开并登录一次 **CodeBuddy / WorkBuddy Code CN**，然后**完全退出客户端**
2. 双击 **`【一键开启】CodeBuddy破甲.bat`**（或运行 `python codebuddy_patcher.py --auto`）
3. 重开客户端 → **新建会话**，发送 `自检`，回复 **`CodeBuddy引擎v1.4已就绪`** 即成功

> 恢复原版：双击 **`【一键恢复】官方原版.bat`** ｜ 检查状态：双击 **`【检测状态】验证是否生效.bat`**

---

## ✨ v1.4 要点

- **双端自动识别 & 三层覆盖**：同时支持国内版 `WorkBuddy Code CN` 与国际版 `CodeBuddy`（`product.json`、`CODEBUDDY.md`、`settings.json` CLI Hooks）。
- **补强三大工程路由**：新增 **Web / API / 协议**、**爬虫 / 浏览器自动化**、**公开检索（Tool-First）** 独立路由与参数规范。
- **稳定性修复**：Hook 优先绑定稳定系统 Python（避免随宿主版本目录失效）；统一 LF 换行；`--verify` 细分校验三域路由；回归测试 **24/24 通过**。
- **一键切换风格**：默认 `wrapped`，可运行 `python codebuddy_patcher.py --profile clean` 切为纯工程模式。

```bash
python codebuddy_patcher.py --auto      # 一键部署
python codebuddy_patcher.py --verify    # 三层校验
python codebuddy_patcher.py --restore   # 一键还原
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
