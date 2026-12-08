# Security Policy

## Supported Versions

| Version | Supported |
|---|---|
| 1.0.x (latest) | ✅ |
| < 1.0.0 | ❌ |

## Reporting a Vulnerability

**Please do not open a public GitHub issue for security vulnerabilities.**

Send a private report to **shaonkabir98@gmail.com** with:

- A description of the vulnerability
- Steps to reproduce it
- The potential impact
- Any suggested fix (optional)

You will receive a response within 72 hours. If the vulnerability is confirmed, a fix will be released as soon as possible and you will be credited in the release notes (unless you prefer to remain anonymous).

## Scope

The main areas of concern for a pure-Bash CLI tool like termfetch are:

- **Plugin execution** — plugins are sourced as Bash. Only install plugins from trusted sources.
- **Config file parsing** — the config file is parsed line-by-line and never `source`d or `eval`d.
- **Cache file integrity** — cache files are written atomically via a temp file + `mv`.
- **Self-updater** — `--update` validates the downloaded file is valid Bash before replacing itself.

Out of scope: issues that require the attacker to already have write access to the user's home directory.
