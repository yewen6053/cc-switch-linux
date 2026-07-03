# cc-switch-linux

> 中文版见下方 / Chinese version below

---

## English

One-click switcher for **codex** and **claude** configs on Linux. A single bash script with a two-level interactive menu — switch by number. No symlinks: the original config files stay regular files and are simply overwritten on switch.

### Features
- Two-level menu: pick `codex` / `claude`, then the profile
- **UI language switchable**: Chinese (default) or English — `cc lang en` / `cc lang zh`
- **Config paths configurable**: auto-respects `CODEX_HOME` / `CLAUDE_CONFIG_DIR`; override via `CC_CODEX_DIR` / `CC_CLAUDE_DIR` / `CC_DATA_DIR` — verify with `cc paths`
- Profiles show a **display name** (Unicode/Chinese OK) for easy recognition
- Add / edit / delete / rename from the menu; a profile can hold **multiple files** (e.g. codex `config.toml` + `auth.json`, claude `settings.json` + `CLAUDE.md`)
- Editor defaults to `nano` (respects `$EDITOR`)
- All selection by **number**, with on-screen key hints; Enter cancels at any prompt
- codex / claude switch independently

### Install
```bash
git clone git@github.com:yewen6053/cc-switch-linux.git
cd cc-switch-linux
./install.sh
source ~/.bashrc
cc
```

### Quick look (Chinese UI, default — run `cc lang en` for English)
```
═══════ 配置切换 ═══════
  1) codex    (当前: default)
  2) claude   (当前: default)
  q) 退出
> 1

═══ codex 配置 ═══
  1) default        — OpenAI  ◀ 当前
  2) kimi           — Moonshot K2
  [数字]切换  n=新建  e=编辑  d=删除  r=改名  b=返回  q=退出
```

### Docs
Detailed guide: [docs/USAGE.en.md](./docs/USAGE.en.md)

### Requires
bash 4+; `nano` optional (falls back to `$EDITOR` / vi).

### License
MIT

---

## 中文

Linux 下 **codex** 与 **claude** 配置的一键切换器。一个 bash 脚本，两级交互菜单，按数字即切。不用软链：原配置文件始终保持普通文件，切换时直接覆盖内容。

### 特性
- 两级菜单：先选 `codex` / `claude`，再选配置
- **界面语言可切换**：默认中文，也可切英文 —— `cc lang zh` / `cc lang en`
- **配置路径可配置**：自动尊重 `CODEX_HOME` / `CLAUDE_CONFIG_DIR`；可用 `CC_CODEX_DIR` / `CC_CLAUDE_DIR` / `CC_DATA_DIR` 覆盖，`cc paths` 核对
- 配置列表显示**全称**（支持中文），方便记忆
- 菜单内增 / 删 / 改；一个 profile 可含**多个文件**（如 codex 的 `config.toml` + `auth.json`，claude 的 `settings.json` + `CLAUDE.md`）
- 编辑器默认 `nano`（尊重 `$EDITOR`）
- 全程**数字选择**，每步有按键提示，输入可随时回车取消
- codex / claude 各自独立切换

### 安装
```bash
git clone git@github.com:yewen6053/cc-switch-linux.git
cd cc-switch-linux
./install.sh
source ~/.bashrc
cc
```

### 示例（默认中文界面，`cc lang en` 切英文）
```
═══════ 配置切换 ═══════
  1) codex    (当前: default)
  2) claude   (当前: default)
  q) 退出
> 1

═══ codex 配置 ═══
  1) default        — OpenAI  ◀ 当前
  2) kimi           — Moonshot K2
  [数字]切换  n=新建  e=编辑  d=删除  r=改名  b=返回  q=退出
```

### 文档
详细说明：[docs/USAGE.zh.md](./docs/USAGE.zh.md)

### 依赖
bash 4+；`nano` 可选（没有则退回 `$EDITOR` / vi）。

### License
MIT
