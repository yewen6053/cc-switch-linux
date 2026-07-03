# cc-switch-linux — English Usage Guide

> 中文: 见 [USAGE.zh.md](./USAGE.zh.md)

`cc` (script name `claude-codex`) is a one-click switcher for **codex** and **claude** configs on Linux. A single bash script with a two-level interactive menu — switch by number.

## 1. What it solves

One machine often holds several codex / claude configs: different providers, accounts, models. Editing `~/.codex/config.toml`, `auth.json`, `~/.claude/settings.json` by hand is slow and error-prone. This tool stores each config set as a named profile and, on switch, **copies** the chosen profile's files over the original config locations. The original files stay regular files — no symlinks.

## 2. Install

```bash
git clone git@github.com:yewen6053/cc-switch-linux.git
cd cc-switch-linux
./install.sh
```

`install.sh` copies `claude-codex` to `~/` and appends the alias `cc='~/claude-codex'` to `~/.bashrc` (idempotent — safe to re-run).

Open a new terminal or `source ~/.bashrc`, then run `cc` from anywhere.

> Requires bash 4+ (associative arrays). Editor defaults to nano; falls back to `$EDITOR` or vi.

## 2.1 UI language

The interface defaults to **Chinese**; you can switch to **English** (single-language, no mixing):

```bash
cc lang zh    # Chinese (default)
cc lang en    # English
```

The choice is persisted in `~/.codex-use/.lang` and survives new terminals. Override per session with `CC_LANG=en cc`.

## 2.2 Config directories (non-default locations)

By default it reads/writes:

- codex → `~/.codex`
- claude → `~/.claude`
- data → `~/.codex-use`

If your codex / claude configs live elsewhere, the script **automatically respects** the official env vars `CODEX_HOME` and `CLAUDE_CONFIG_DIR`. You can also override explicitly (put in `~/.bashrc` to persist):

| Var | Purpose | Default |
|---|---|---|
| `CC_CODEX_DIR` | codex config dir | `$CODEX_HOME` or `~/.codex` |
| `CC_CLAUDE_DIR` | claude config dir | `$CLAUDE_CONFIG_DIR` or `~/.claude` |
| `CC_DATA_DIR` | this tool's data dir | `~/.codex-use` |

e.g. codex installed at `~/.config/codex`:
```bash
export CC_CODEX_DIR="$HOME/.config/codex"
```

Verify the resolved paths any time with `cc paths`:
```bash
$ cc paths
data    : /home/you/.codex-use
codex   : /home/you/.codex
claude  : /home/you/.claude
```

## 3. Quick start

```
$ cc

═══════ 配置切换 / config switch ═══════
  1) codex    (当前 / now: default)
  2) claude   (当前 / now: default)
  q) 退出 / quit
> 1

═══ codex 配置 / profiles ═══
  1) default        — OpenAI  ◀ 当前
  2) kimi           — Moonshot K2
  [数字]切换  n=新建  e=编辑  d=删除  r=改名  b=返回  q=退出
> 2
  写入 / wrote /home/you/.codex/config.toml
  写入 / wrote /home/you/.codex/auth.json
  ✓ codex -> kimi (Moonshot K2)
```

On first run it snapshots the currently active config into a `default` profile, so switching is never destructive.

## 4. Menu keys

### Level 1 (pick tool)
| Key | Action |
|---|---|
| `1` | codex configs |
| `2` | claude configs |
| `q` | quit |

### Level 2 (pick profile)
| Key | Action |
|---|---|
| number | switch to that profile |
| `n` | new profile (seeded from current config; editor opens to change base_url/model/key/title) |
| `e` | edit: pick profile, then file submenu |
| `d` | delete (must switch away from the active one first; asks confirmation) |
| `r` | rename (change slug + title in one step; Enter keeps original) |
| `b` | back |
| `q` | quit |

### File-edit submenu (after `e`)
| Key | Action |
|---|---|
| number | open that file in the editor |
| `a` | add a file (type a name like `settings.json`; copied from target dir if it exists there, else created empty) |
| `t` | change the display title (Unicode/Chinese OK) |
| `r` | remove a file |
| `b` | back |

## 5. Subcommands (for scripts / automation)

```bash
cc                    # interactive menu
cc list               # list all
cc paths              # show resolved config directories
cc lang zh|en         # set UI language (Chinese/English)
cc codex kimi         # switch directly to codex/kimi
cc claude default     # switch directly to claude/default
cc help               # help
```

## 6. Data layout

```
~/.codex-use/
  codex/<slug>/    config.toml + auth.json + .title (display name)
  claude/<slug>/   settings.json + ... + .title
  .active-codex    # active slug for codex
  .active-claude   # active slug for claude
```

Switch = copy the profile's data files over:

- codex → `~/.codex/` (`config.toml`, `auth.json`, …)
- claude → `~/.claude/` (`settings.json`, `keybindings.json`, …)

`.title` holds the display name and is never written out on switch.

## 7. Typical flow: add a provider

1. Make sure the currently active config is one you've already saved as a profile.
2. `cc` → codex → `n` → slug `kimi`, title `Moonshot K2`.
3. The editor opens; change `base_url` / `model` / `OPENAI_API_KEY` to the new provider.
4. Save & exit; answer `Y` to "switch now?".
5. Switch back any time via `cc` → number.

A profile can hold multiple files (`e` → `a add file`), e.g. manage `settings.json` + `CLAUDE.md` + `keybindings.json` together for claude.

## 8. Troubleshooting

- **`cc: command not found`**: open a new terminal, or `source ~/.bashrc`.
- **`cc` triggers the C compiler**: the alias isn't loaded; ensure `alias cc='~/claude-codex'` is in `~/.bashrc` and sourced.
- **Garbled title display**: a byte was lost during the original input (paste / IME switch). `cc` → tool → `r` rename → re-enter the title to fix.
- **A stray `default` appears after rename**: a fixed bug; with the current version `bootstrap` no longer recreates `default` on rename.
- **Switch has no effect**: check write permission on the target dir; run `cc paths` to confirm the codex/claude dirs point where your configs actually live (set `CC_CODEX_DIR` / `CC_CLAUDE_DIR` if not default); verify `config.toml` (codex) / `settings.json` (claude) actually changed.
- **Use a different editor**: `export EDITOR=vim` (or code/nvim …) then `cc`.

## 9. Uninstall

```bash
rm ~/claude-codex
sed -i "/alias cc='~\/claude-codex'/d" ~/.bashrc   # remove alias
source ~/.bashrc
# Profile data stays in ~/.codex-use/; optionally:
# rm -rf ~/.codex-use
```
