# Changelog

All notable changes to termfetch are documented in this file.

Format: [Keep a Changelog 1.0.0](https://keepachangelog.com/en/1.0.0/) ·
Versioning: [Semantic Versioning 2.0.0](https://semver.org/)

---

## [Unreleased]

---

## [1.0.0] — 2024-12-08

### Added

- Initial public release
- **9 truecolor gradient presets:** `dracula` `nord` `gruvbox` `catppuccin` `solarized` `cyberpunk` `sunset` `ocean` `matrix`
- **Custom gradients** via `--gradient '#rrggbb:#rrggbb'` with vertical / horizontal / diagonal blending (`--gradient-dir`)
- **9 ASCII logos:** android, termux, arch, ubuntu, debian, kali, alpine, fedora, tux; custom logo via `--logo-file`
- **Rainbow mode** (`-r / --rainbow`) with 14-step 256-color cycle
- **256-color fallback** when truecolor is not available; auto-detected, overridable with `--truecolor`
- **20 information modules:** device, os, kernel, uptime, packages, shell, terminal, cpu, temp, load, procs, memory, swap, storage, battery, wifi, ip, pubip, dev, locale, date
- **Health-colored progress bars** (green → yellow → red) in blocks, dots or ASCII style
- **Live `--watch` mode** with memory sparkline (▁▂▃▄▅▆▇█)
- **Parallel background jobs** for slow modules (packages, battery, wifi, pubip, dev, temp)
- **Persistent per-module cache** (packages 10 min · dev 1 h · public IP 5 min · battery/wi-fi 15 s)
- **`--json`** machine-readable output with `_percent` fields for numeric modules
- **`--env`** shell-assignment output: `eval "$(termfetch --env)"`
- **`--oneline`** compact summary line
- **`--check`** health monitor with configurable thresholds and Termux push notifications
- **Plugin system:** `--init-plugin <name>` scaffolds a module; `--no-plugins` disables all
- **Config file** (`--init-config`) — parsed, never executed; flags always override
- **Bash and Zsh shell completions** (`--completion bash|zsh`)
- **`--doctor`** dependency checker
- **`--update`** self-updater with Bash syntax validation before replacing itself
- **Adaptive layout** — logo stacks above info on terminals narrower than logo + info width
- **`NO_COLOR` support**, `--plain`, `--force-color`
- **`install.sh`** — universal one-line installer; tries `pkg install termfetch` on Termux first; supports `--uninstall` and `--prefix`
- **npm package** — bundles script directly; thin Node.js shim; works offline; `npx termfetch`
- **Termux `pkg` package** (`termux-pkg/build.sh`) — ready to submit to termux-packages
- **GitHub Actions CI** — shellcheck, bash syntax, smoke tests, automated GitHub Release on tag
- **32 smoke tests** (`tests/smoke.sh`)
- MIT license

[Unreleased]: https://github.com/shaonkabir8/termfetch/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/shaonkabir8/termfetch/releases/tag/v1.0.0
