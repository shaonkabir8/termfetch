# Contributing to termfetch

Thank you for taking the time to contribute! 🎉  
This document covers everything you need to get a pull request merged.

---

## 📋 Table of Contents

- [Code of Conduct](#code-of-conduct)
- [How to contribute](#how-to-contribute)
- [Development setup](#development-setup)
- [Running tests](#running-tests)
- [Coding standards](#coding-standards)
- [Commit messages](#commit-messages)
- [Pull request checklist](#pull-request-checklist)

---

## Code of Conduct

This project follows the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md).  
By participating you agree to uphold a welcoming, respectful environment.

---

## How to contribute

### 🐛 Reporting a bug

1. Search [existing issues](https://github.com/shaonkabir8/termfetch/issues) first.
2. If none match, open a new issue using the **Bug report** template.
3. Include: Termux/OS version, `bash --version`, `termfetch --version`, the exact command run, and the full output.

### 💡 Suggesting a feature

Open an issue using the **Feature request** template before writing any code.  
Describe the use case, not just the solution.

### 🔧 Submitting a pull request

1. Fork the repository.
2. Create a branch: `git checkout -b feat/my-feature` or `git checkout -b fix/the-bug`.
3. Make your changes (see [Coding standards](#coding-standards)).
4. Run the [test suite](#running-tests) — all 32 tests must pass.
5. Commit using the [Conventional Commits](#commit-messages) format.
6. Push and open a PR against `main`.

---

## Development setup

```bash
git clone https://github.com/YOUR_USERNAME/termfetch.git
cd termfetch

# Optional: install shellcheck for linting
# Termux:
pkg install shellcheck
# Debian / Ubuntu:
sudo apt install shellcheck
# macOS:
brew install shellcheck
```

No build step — `termfetch` is a single executable Bash script.

---

## Running tests

```bash
# Syntax check
bash -n termfetch

# Lint
shellcheck -S warning termfetch

# Full smoke suite (32 tests)
bash tests/smoke.sh ./termfetch
```

All three must pass before a PR can be merged.

---

## Coding standards

### Core rules

- **Pure Bash only** in the main `termfetch` script — no Python, Perl, awk (except inside command substitutions where already used), or other interpreters for core logic.
- **Zero required dependencies** — every external tool (`jq`, `termux-api`, `curl`, `getprop`) must be optional with a silent, graceful fallback.
- Use `has cmd` before calling any external command.
- Wrap potentially slow external calls with `tmo` (3-second timeout).
- Keep all variables locally scoped inside functions with `local`.
- Use `[[ … ]]` for regex and pattern matching; `[ … ]` for POSIX file tests.
- Avoid `eval` entirely.

### Adding a new module

1. Write a function `mod_<name>()` that sets `RET` (string), and optionally `PCT` (0–100 integer) and `CL` (`good` | `warn` | `bad`).
2. Add the name to `ALL_MODULES` in the header variables.
3. Add a label to `label_of()`.
4. If it is slow (>100 ms typical), add it to `SLOW_MODULES`.
5. Add a smoke test in `tests/smoke.sh`.

### Adding a new logo

1. Write a function `logo_<name>()` that sets `LOGO_COLOR` (ANSI code) and `LOGO` (array of strings).
2. Add the name to `LOGO_LIST` in the header.
3. All lines in the logo should be the same display width for clean alignment.

---

## Commit messages

This project follows [Conventional Commits 1.0.0](https://www.conventionalcommits.org/).

```
<type>(<scope>): <short summary>
```

### Types

| Type | When to use |
|---|---|
| `feat` | A new feature or module |
| `fix` | A bug fix |
| `perf` | A performance improvement |
| `refactor` | Code change that is not a feat or fix |
| `style` | Whitespace, formatting, comments (no logic change) |
| `test` | Adding or fixing tests |
| `docs` | Documentation only |
| `chore` | Build process, CI, release tooling |
| `ci` | CI workflow changes |

### Scopes (optional but helpful)

`logo` · `module` · `render` · `color` · `cache` · `plugin` · `config` · `cli` · `install` · `npm` · `termux-pkg` · `ci` · `docs`

### Examples

```
feat(module): add locale module showing LC_ALL/LANG
fix(cache): handle empty battery JSON without crashing
perf(render): skip logo colorization when USE_COLOR=0
docs: add plugin authoring guide to README
chore(release): bump version to 1.1.0
ci: add shellcheck to GitHub Actions workflow
```

### Breaking changes

Append `!` after the type and add a `BREAKING CHANGE:` footer:

```
feat(cli)!: rename --bar to --bar-style

BREAKING CHANGE: the --bar flag has been renamed to --bar-style.
Users must update their config files and scripts accordingly.
```

---

## Pull request checklist

Before marking your PR as ready for review, confirm all of these:

- [ ] `bash -n termfetch` passes
- [ ] `shellcheck -S warning termfetch` passes (or any warnings are justified and noted)
- [ ] `bash tests/smoke.sh ./termfetch` passes (32/32)
- [ ] New feature has at least one smoke test
- [ ] No required new dependencies introduced
- [ ] Commit messages follow [Conventional Commits](#commit-messages)
- [ ] README updated if a new flag, module, preset or logo was added
- [ ] CHANGELOG.md entry added under `[Unreleased]`
