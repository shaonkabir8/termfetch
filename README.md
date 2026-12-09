<div align="center">

# 🖥️ termfetch

**The most feature-rich animated system-info fetcher for Termux and Linux.**

*Combines neofetch · fastfetch · btop · screenfetch · pfetch in one dependency-free bash script.*

[![Version](https://img.shields.io/github/v/release/shaonkabir8/termfetch?label=version&color=brightgreen)](https://github.com/shaonkabir8/termfetch/releases)
[![npm](https://img.shields.io/npm/v/@shaonkabir8/termfetch?color=red&logo=npm)](https://www.npmjs.com/package/@shaonkabir8/termfetch)
[![npm downloads](https://img.shields.io/npm/dm/@shaonkabir8/termfetch?color=red&logo=npm)](https://www.npmjs.com/package/@shaonkabir8/termfetch)
[![CI](https://github.com/shaonkabir8/termfetch/actions/workflows/ci.yml/badge.svg)](https://github.com/shaonkabir8/termfetch/actions)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Shell: Bash](https://img.shields.io/badge/shell-bash-lightgrey?logo=gnubash)](https://www.gnu.org/software/bash/)
[![Platform](https://img.shields.io/badge/platform-Termux%20%7C%20Android%20%7C%20Linux%20%7C%20macOS-orange)](https://termux.dev)
[![Dependency free](https://img.shields.io/badge/dependencies-zero-success)](https://github.com/shaonkabir8/termfetch)

</div>

---

## 📖 Table of Contents

- [What is termfetch?](#-what-is-termfetch)
- [Features at a glance](#-features-at-a-glance)
- [Architecture overview](#-architecture-overview)
- [Installation](#-installation)
- [Quick start](#-quick-start)
- [Gradients and themes](#-gradients-and-themes)
- [Information modules](#-information-modules)
- [Performance](#-performance)
- [Health monitoring](#-health-monitoring)
- [Plugin system](#-plugin-system)
- [Configuration](#-configuration)
- [Shell completions](#-shell-completions)
- [Output formats](#-output-formats)
- [Live watch mode](#-live-watch-mode)
- [How the npm package works](#-how-the-npm-package-works)
- [Optional Termux extras](#-optional-termux-extras)
- [Contributing](#-contributing)
- [Related tools](#-related-tools)
- [License](#-license)

---

## 🤔 What is termfetch?

**termfetch** is a fast, beautiful, fully animated terminal system-information fetcher built primarily for **Termux on Android**, while running equally well on any Linux or macOS system.

It was built to replace the need for installing neofetch, fastfetch, screenfetch, pfetch, btop, macchina and onefetch separately — all their most useful features live in a single 1 000-line pure-Bash file that starts in under 20 ms on a warm cache and requires **zero dependencies** for its core output.

---

## ✨ Features at a glance

| Category | What you get |
|---|---|
| 🎨 **Visuals** | 9 truecolor gradient presets, custom `#rrggbb:#rrggbb` gradients, rainbow mode, 256-color fallback |
| 🖼️ **Logos** | 9 built-in ASCII logos: Android, Termux, Arch, Ubuntu, Debian, Kali, Alpine, Fedora, Tux; custom logo files |
| 📊 **Modules** | 20 information modules covering device, OS, kernel, CPU, memory, storage, battery, Wi-Fi and more |
| ⚡ **Speed** | Parallel background jobs + per-module cache; warm runs in ~20 ms |
| 📡 **Monitoring** | `--check` health mode with configurable thresholds and Termux push notifications |
| 🔌 **Extensible** | Plugin system: drop a `.sh` file, enable it, done |
| 🛠️ **Output** | JSON, shell-assignment `--env`, single-line `--oneline`, live `--watch` with memory sparkline |
| 📱 **Adaptive** | Logo stacks above info automatically on narrow phone screens |

---

## 🏗️ Architecture overview

```
termfetch (single bash script)
│
├── Argument parsing     ← flags always override config
├── Config file loader   ← ~/.config/termfetch/config (parsed, never sourced)
├── Plugin loader        ← ~/.config/termfetch/modules/*.sh
│
├── Logos (9 built-in)
│   └── colorize_logo_line()  ← truecolor / 256-color / rainbow gradient
│
├── Modules (20 built-in)
│   ├── Fast (inline): device, os, kernel, uptime, shell, terminal, cpu,
│   │                   load, procs, memory, swap, storage, ip, locale, date
│   └── Slow (parallel + cached): packages, battery, wifi, pubip, dev, temp
│
├── Renderers
│   ├── render_normal()  ← side-by-side or stacked logo + info table
│   ├── render_json()    ← machine-readable JSON
│   ├── render_env()     ← shell variable assignments
│   └── render_oneline() ← single-line summary
│
└── Tools
    ├── --check    ← health monitor
    ├── --doctor   ← dependency checker
    ├── --update   ← self-updater
    └── --watch    ← live refresh with memory sparkline
```

---

## 📦 Installation

### Termux — via `pkg` (recommended)

```bash
pkg install termfetch
```

### One-line installer — Termux and Linux

```bash
curl -fsSL https://raw.githubusercontent.com/shaonkabir8/termfetch/main/install.sh | bash
```

The installer tries `pkg install termfetch` on Termux first, then falls back to a direct download. Shell completions are installed automatically.

**Uninstall:**

```bash
curl -fsSL https://raw.githubusercontent.com/shaonkabir8/termfetch/main/install.sh | bash -s -- --uninstall
```

### npm / npx

```bash
# Global install — adds `termfetch` to your PATH
npm install -g @shaonkabir8/termfetch

# Run once without installing
npx @shaonkabir8/termfetch
```

> The package lives under the `@shaonkabir8` scope because the unscoped `termfetch` name on npm belongs to an unrelated project. The command it installs is still `termfetch`.
>
> Windows is not supported — termfetch is a Bash script. Use [WSL](https://docs.microsoft.com/en-us/windows/wsl/install) on Windows.

### Manual install

```bash
git clone https://github.com/shaonkabir8/termfetch.git
cd termfetch

# Termux
cp termfetch "$PREFIX/bin/" && chmod +x "$PREFIX/bin/termfetch"

# Linux / macOS
sudo cp termfetch /usr/local/bin/ && sudo chmod +x /usr/local/bin/termfetch
```

### Self-update

```bash
termfetch --update
```

---

## 🚀 Quick start

```bash
termfetch                                   # default view
termfetch --preset dracula                  # truecolor gradient logo
termfetch --gradient '#ff5f6d:#ffc371'      # custom two-stop gradient
termfetch --gradient-dir d                  # diagonal gradient direction
termfetch -l arch -r                        # Arch logo + rainbow mode
termfetch -m os,cpu,temp,memory             # pick exactly which modules
termfetch --add dev,date                    # add modules to defaults
termfetch --hide ip                         # hide specific modules
termfetch -w 2                              # live view, refresh every 2 s
termfetch --oneline                         # compact single-line summary
termfetch --json                            # machine-readable JSON
termfetch --json | jq .memory              # pipe to jq
eval "$(termfetch --env)"; echo "$TF_OS"   # use values in scripts
termfetch --check --notify                  # health check + notification
termfetch --check --warn mem=85,battery=20  # custom thresholds
termfetch --doctor                          # check available dependencies
termfetch --init-config                     # create config file
```

---

## 🎨 Gradients and themes

### Built-in gradient presets

| Preset | From | To | Character |
|---|---|---|---|
| `dracula` | Purple `#bd93f9` | Mint `#ff79c6` | Dark + vibrant |
| `nord` | Frost Blue `#88c0d0` | Sage `#a3be8c` | Cool + minimal |
| `gruvbox` | Warm Yellow `#fabd2f` | Orange `#fe8019` | Warm + retro |
| `catppuccin` | Lavender `#cba6f7` | Periwinkle `#89b4fa` | Soft + pastel |
| `solarized` | Cerulean `#268bd2` | Olive `#859900` | Muted + classic |
| `cyberpunk` | Magenta `#ff00c8` | Cyan `#00f0ff` | Neon + sharp |
| `sunset` | Coral `#ff5e62` | Gold `#ffc371` | Warm + glowing |
| `ocean` | Teal `#00ffc8` | Cobalt `#0078ff` | Deep + cool |
| `matrix` | Bright Green `#00ff41` | Dark Green `#008f11` | Classic hacker |

```bash
termfetch --preset <name>
termfetch --gradient '#ff0000:#0000ff'   # any two hex colors
termfetch --gradient-dir v               # vertical (default)
termfetch --gradient-dir h               # horizontal
termfetch --gradient-dir d               # diagonal
termfetch --truecolor false              # force 256-color fallback
```

### Named themes (single color accent)

`green` · `cyan` · `magenta` · `yellow` · `red` · `blue` · `white` · `orange` · `pink` · `purple` · any 0–255

```bash
termfetch --theme cyan
termfetch --theme 141   # 256-color index
```

### Bar styles

```bash
termfetch --bar-style blocks   # ████░░░░  (default)
termfetch --bar-style dots     # ●●●●○○○○
termfetch --bar-style ascii    # [####----]
```

---

## 📊 Information modules

**Default set:** `device os kernel uptime packages shell terminal cpu memory swap storage battery ip`

**All 20 modules:**

| Module | What it shows | Notes |
|---|---|---|
| `device` | Manufacturer + model (Android) or product name (Linux) | |
| `os` | Android version + API level, or Linux pretty name | |
| `kernel` | `uname -r` | |
| `uptime` | Days, hours, minutes | |
| `packages` | Installed package count + manager | dpkg / pacman / apk |
| `shell` | Shell name + version | |
| `terminal` | Termux version or `$TERM_PROGRAM` | |
| `cpu` | Model + core count | Hardware field on Android |
| `temp` | Temperature in °C, health-colored | `/sys/thermal` or battery sensor |
| `load` | 1 / 5 / 15-minute load averages | |
| `procs` | Running process count | May be hidden on locked Android |
| `memory` | Used / total MiB + bar | |
| `swap` | Swap used / total + bar | |
| `storage` | Home partition used / total + bar | |
| `battery` | Charge % + status, health-colored | Termux API or `/sys` |
| `wifi` | SSID + signal strength | Requires `termux-api` + `jq` |
| `ip` | Local IPv4 address | |
| `pubip` | Public IP address | Opt-in; one `curl` request |
| `dev` | python · node · git · clang · go · rust versions | Only installed ones |
| `locale` | `$LC_ALL` / `$LANG` | |
| `date` | Day, date, time | |

```bash
termfetch -m os,kernel,cpu,memory     # exact set
termfetch --add dev,date              # add to defaults
termfetch --hide ip,locale            # remove from defaults
termfetch -m all                      # every module
termfetch --public-ip                 # adds pubip to defaults
```

---

## ⚡ Performance

Slow modules (`packages`, `battery`, `wifi`, `pubip`, `dev`, `temp`) run as **parallel background jobs** and their results are **cached**:

| Module | Cache TTL |
|---|---|
| `packages` | 10 minutes |
| `dev` (tool versions) | 1 hour |
| `pubip` | 5 minutes |
| `battery` | 15 seconds |
| `wifi` | 15 seconds |

| Scenario | Time |
|---|---|
| Two 1-second modules, serial | ~2.0 s |
| Two 1-second modules, parallel | ~1.0 s |
| Warm cache (all modules) | ~20 ms |

```bash
termfetch --no-cache     # skip cache this run
termfetch --clear-cache  # delete all cached results
termfetch --no-parallel  # serial execution (for debugging)
termfetch --time         # print render time to stderr
```

---

## 📡 Health monitoring

```bash
termfetch --check
# → OK — memory, storage, battery and temperature look healthy
# → WARN: memory at 92% (limit 90%)  → exits with code 1

termfetch --check --warn mem=85,battery=20,temp=42
termfetch --check --notify   # Termux push notification on warnings
```

**Default thresholds:**

| Metric | Threshold |
|---|---|
| Memory | 90% |
| Storage | 90% |
| Battery | 15% (non-charging) |
| Temperature | 45 °C |

**Run every 15 minutes via cron on Termux:**

```bash
pkg install cronie termux-api
crond
(crontab -l 2>/dev/null; echo '*/15 * * * * termfetch --check --notify') | crontab -
```

---

## 🔌 Plugin system

```bash
termfetch --init-plugin weather     # scaffold plugin at
                                    # ~/.config/termfetch/modules/weather.sh
termfetch --add weather             # enable it
termfetch --no-plugins              # disable all plugins
```

A plugin is a plain Bash file that defines `mod_<name>()` and sets `RET`:

```bash
# ~/.config/termfetch/modules/weather.sh
LBL_weather="Weather"

mod_weather() {
  RET="$(curl -fsS --max-time 3 'wttr.in/?format=%c+%t' 2>/dev/null)"
  # PCT=42    # optional 0–100 → draws a health-colored progress bar
  # CL=good   # optional: good | warn | bad  (overrides bar color logic)
}
```

> ⚠️ **Security:** plugins run with your user permissions. Only install plugins from sources you trust. Review every `.sh` file before adding it.

---

## ⚙️ Configuration

```bash
termfetch --init-config    # creates ~/.config/termfetch/config
```

The config file is **parsed line by line** — it is never `source`d. Command-line flags always override it.

```ini
# ~/.config/termfetch/config

logo         = auto          # auto | android | termux | arch | ubuntu | …
preset       =               # dracula | nord | gruvbox | cyberpunk | …
gradient_dir = v             # v | h | d
truecolor    = auto          # auto | true | false
modules      = device,os,kernel,uptime,packages,shell,terminal,cpu,memory,swap,storage,battery,ip
hide         =
bar_style    = blocks        # blocks | dots | ascii
layout       = auto          # auto | side | stack
rainbow      = false
palette      = true
public_ip    = false
cache        = true
parallel     = true
plugins      = true

# health check thresholds (percent / degrees C)
warn_mem     = 90
warn_storage = 90
warn_battery = 15
warn_temp    = 45
```

---

## 🐚 Shell completions

```bash
# Bash — add to ~/.bashrc
eval "$(termfetch --completion bash)"

# Zsh — add to ~/.zshrc
eval "$(termfetch --completion zsh)"
```

Tab-completes all flags, module names, logo names, preset names, and gradient directions.

---

## 📤 Output formats

### JSON

```bash
termfetch --json
# {
#   "termfetch": "1.0.0",
#   "user": "user",
#   "host": "localhost",
#   "os": "Android 14 (API 34)",
#   "memory": "2048MiB / 8192MiB",
#   "memory_percent": 25,
#   …
# }

termfetch --json | jq .memory_percent
```

### Shell variable export

```bash
eval "$(termfetch --env)"
echo "$TF_OS"           # Android 14 (API 34)
echo "$TF_MEMORY"       # 2048MiB / 8192MiB
echo "$TF_MEMORY_PERCENT"  # 25
```

### Single-line summary

```bash
termfetch --oneline
# user@localhost · Android 14 (API 34) · up 3h 22m · RAM 25% · 85% (charging)
```

---

## 📺 Live watch mode

```bash
termfetch --watch 2    # refresh every 2 seconds
                       # press q to quit
```

While running in watch mode, the memory module displays a **sparkline** (▁▂▃▄▅▆▇█) of the last 20 readings so you can see memory trends over time.

---

## 📦 How the npm package works

The npm package **bundles the `termfetch` Bash script directly** — no network requests at install time, no postinstall downloads. A thin Node.js shim (`bin/termfetch.js`) locates `bash` on your system (including Termux's path at `/data/data/com.termux/files/usr/bin/bash`) and executes the bundled script, passing all arguments through unchanged.

```
npm install -g @shaonkabir8/termfetch
        │
        └── installs
              ├── termfetch          ← the actual bash script (41 KB)
              └── bin/termfetch.js   ← thin Node shim (~2 KB)
                      │
                      └── spawnSync("bash", ["termfetch", ...args])
```

This means `npx @shaonkabir8/termfetch` works **offline** after the first download, and the script itself has zero Node.js dependencies at runtime.

---

## 📱 Optional Termux extras

The core script works without any extras. These unlock additional modules:

```bash
pkg install termux-api jq
```

Also install the **[Termux:API](https://f-droid.org/packages/com.termux.api/)** companion app from F-Droid.

| Extra | Unlocks |
|---|---|
| `termux-api` + `jq` | `battery`, `wifi`, `--notify` |
| `termux-api` only | `--check --notify` |
| `curl` | `pubip`, `--update` |

```bash
termfetch --doctor   # see exactly what is and isn't available
```

---

## 🤝 Contributing

Contributions are very welcome — new logos, modules, device-specific fixes, and bug reports all help.

### Before opening a pull request

```bash
bash -n termfetch                    # Bash syntax check
shellcheck -S warning termfetch      # lint (pkg install shellcheck)
bash tests/smoke.sh ./termfetch      # 32 smoke tests
```

### Guidelines

- Keep the core script **pure Bash** with **zero required dependencies**
- External tools (`jq`, `termux-api`, `curl`) must always be optional with graceful fallback
- One PR per feature or fix
- Add a smoke test for any new flag or module

See [CONTRIBUTING.md](CONTRIBUTING.md) for the full guide.

---

## 🔗 Related tools

termfetch draws inspiration from and improves upon:

[neofetch](https://github.com/dylanaraps/neofetch) ·
[fastfetch](https://github.com/fastfetch-cli/fastfetch) ·
[screenfetch](https://github.com/KittyKatt/screenFetch) ·
[pfetch](https://github.com/dylanaraps/pfetch) ·
[btop](https://github.com/aristocratos/btop) ·
[macchina](https://github.com/Macchina-CLI/macchina) ·
[onefetch](https://github.com/o2sh/onefetch) ·
[archey4](https://github.com/HorlogeSkynet/archey4)

---

## 📄 License

[MIT](LICENSE) © 2024 [Shaon Kabir](https://github.com/shaonkabir8)
