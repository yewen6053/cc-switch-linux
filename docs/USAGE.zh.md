# cc-switch-linux 中文使用说明

> English: see [USAGE.en.md](./USAGE.en.md)

`cc`（脚本名 `claude-codex`）是 Linux 下 **codex** 与 **claude** 配置的一键切换器。一个 bash 脚本，两级交互菜单，按数字即切。

## 1. 它解决什么

一台机器上常有多套 codex / claude 配置：不同供应商、不同账号、不同模型。手动改 `~/.codex/config.toml`、`auth.json`、`~/.claude/settings.json` 又慢又容易错。本工具把每套配置存成命名 profile，切换时把所选 profile 的文件**复制覆盖**回原配置位置。原文件始终保持普通文件、不搞软链。

## 2. 安装

```bash
git clone git@github.com:yewen6053/cc-switch-linux.git
cd cc-switch-linux
./install.sh
```

`install.sh` 把 `claude-codex` 放到 `~/`，并在 `~/.bashrc` 追加别名 `cc='~/claude-codex'`（幂等，重复运行安全）。

新开终端或 `source ~/.bashrc` 后，任意目录敲 `cc` 即可。

> 依赖：bash 4+（用到关联数组）。编辑器默认 nano，没有则退回 `$EDITOR` 或 vi。

## 2.1 界面语言

界面默认**中文**，也可切**英文**（纯单语，不混排）：

```bash
cc lang zh    # 中文 (默认)
cc lang en    # English
```

设置记忆在 `~/.codex-use/.lang`，新开终端仍生效。临时覆盖可用环境变量：`CC_LANG=en cc`。

## 2.2 配置目录（适配非默认位置）

默认认读取/写入：

- codex → `~/.codex`
- claude → `~/.claude`
- 数据 → `~/.codex-use`

如果你的 codex / claude 配置不在默认位置，脚本会**自动尊重**官方环境变量 `CODEX_HOME`、`CLAUDE_CONFIG_DIR`。也可用下列环境变量显式覆盖（写进 `~/.bashrc` 即可长期生效）：

| 变量 | 作用 | 默认 |
|---|---|---|
| `CC_CODEX_DIR` | codex 配置目录 | `$CODEX_HOME` 或 `~/.codex` |
| `CC_CLAUDE_DIR` | claude 配置目录 | `$CLAUDE_CONFIG_DIR` 或 `~/.claude` |
| `CC_DATA_DIR` | 本工具数据目录 | `~/.codex-use` |

例：codex 装在 `~/.config/codex`：
```bash
export CC_CODEX_DIR="$HOME/.config/codex"
```

用 `cc paths` 随时核对当前解析出的路径：
```bash
$ cc paths
data    : /home/you/.codex-use
codex   : /home/you/.codex
claude  : /home/you/.claude
```

## 3. 快速上手

```
$ cc

═══════ 配置切换 ═══════
  1) codex    (当前: default)
  2) claude   (当前: default)
  q) 退出
> 1

═══ codex 配置 ═══
  1) default        — OpenAI  ◀ 当前
  2) kimi           — Moonshot K2
  [数字]切换  n=新建  e=编辑  d=删除  r=改名  b=返回  q=退出
> 2
  写入 /home/you/.codex/config.toml
  写入 /home/you/.codex/auth.json
  ✓ codex -> kimi (Moonshot K2)
```

首次运行会自动把当前生效的配置快照为 `default` profile，之后才允许切换，避免覆盖丢失。

## 4. 菜单按键

### 一级菜单（选工具）
| 按键 | 作用 |
|---|---|
| `1` | 进入 codex 配置 |
| `2` | 进入 claude 配置 |
| `q` | 退出 |

### 二级菜单（选配置）
| 按键 | 作用 |
|---|---|
| 数字 | 切换到该配置 |
| `n` | 新建配置（以当前配置为模板，进编辑器改 base_url/model/key/全称） |
| `e` | 编辑：先选配置，再进文件子菜单 |
| `d` | 删除（当前在用的需先切走，且二次确认） |
| `r` | 改名（一步改 slug + 全称，任一项回车即保留原值） |
| `b` | 返回上级 |
| `q` | 退出 |

### 文件编辑子菜单（`e` 进入后）
| 按键 | 作用 |
|---|---|
| 数字 | 用编辑器打开该文件 |
| `a` | 添加文件（输入文件名，如 `settings.json`；若目标目录已有同名则复制过来，否则新建空文件） |
| `t` | 改全称（显示名，支持中文） |
| `r` | 移除某文件 |
| `b` | 返回 |

## 5. 子命令（脚本/自动化用）

```bash
cc                    # 交互菜单
cc list               # 列出全部
cc paths              # 显示当前解析出的配置目录
cc lang zh|en         # 设置界面语言 (中文/英文)
cc codex kimi         # 直接切到 codex/kimi
cc claude default     # 直接切到 claude/default
cc help               # 帮助
```

## 6. 数据结构

```
~/.codex-use/
  codex/<slug>/    config.toml + auth.json + .title(全称)
  claude/<slug>/   settings.json + ... + .title
  .active-codex    # 记录 codex 当前选中的 slug
  .active-claude   # 记录 claude 当前选中的 slug
```

切换 = 把 profile 目录里的数据文件复制覆盖到：

- codex → `~/.codex/`（`config.toml`、`auth.json`、…）
- claude → `~/.claude/`（`settings.json`、`keybindings.json`、…）

`.title` 文件存全称（显示用），切换时不写出去。

## 7. 典型场景：新增一套供应商

1. 先把当前在用的配置切到一套**已存档**的 profile（确保当前 `~/.codex/config.toml` 是某套已知配置）。
2. `cc` → codex → `n` 新建 → slug 填 `kimi`，全称填 `Moonshot K2`。
3. 编辑器自动打开，把 `base_url` / `model` / `OPENAI_API_KEY` 改成新供应商的。
4. 保存退出，确认 `立即切换 ? Y`。
5. 之后随时 `cc` → 数字切回。

一个 profile 可以挂多个文件（`e` → `a 添加文件`），比如给 claude 同时管 `settings.json` + `CLAUDE.md` + `keybindings.json`。

## 8. 故障排查

- **`cc` 提示 command not found**：新开终端，或 `source ~/.bashrc`。
- **`cc` 触发了 C 编译器**：别名没生效，确认 `~/.bashrc` 里有 `alias cc='~/claude-codex'` 并已 source。
- **全称显示乱码**：当初输入时丢字节（粘贴/输入法切换瞬间）。`cc` → 对应 tool → `r` 改名 → 新全称重新输入即可修复。
- **改名后多出一个 default**：旧版本 bug，已修复；升级后 `bootstrap` 不再在改名时重建 default。
- **切换没生效**：检查目标目录写权限；用 `cc paths` 确认 codex/claude 目录是否指向你实际配置位置（不在默认位置就设 `CC_CODEX_DIR` / `CC_CLAUDE_DIR`）；codex 看 `config.toml`，claude 看 `settings.json` 是否已更新。
- **想用别的编辑器**：`export EDITOR=vim`（或 code/nvim 等）后再 `cc`。

## 9. 卸载

```bash
rm ~/claude-codex
sed -i "/alias cc='~\/claude-codex'/d" ~/.bashrc   # 删别名
source ~/.bashrc
# 配置数据保留在 ~/.codex-use/, 可选删除:
# rm -rf ~/.codex-use
```
