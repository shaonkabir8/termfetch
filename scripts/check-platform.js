#!/usr/bin/env node
'use strict';

/**
 * Runs at two points:
 *   1. postinstall — warns if platform is unsupported, never hard-fails
 *      (hard-failing postinstall breaks `npm install` for everyone)
 *   2. prepublishOnly (--self-check) — validates the package is ready to publish
 */

const os = require('os');
const fs = require('fs');
const path = require('path');
const selfCheck = process.argv.includes('--self-check');

const platform = os.platform();
const root = path.join(__dirname, '..');

// ── prepublishOnly self-check ─────────────────────────────────
if (selfCheck) {
  const errors = [];
  const script = path.join(root, 'termfetch');
  const shim   = path.join(root, 'bin', 'termfetch.js');
  const pkg    = JSON.parse(fs.readFileSync(path.join(root, 'package.json'), 'utf8'));

  if (!fs.existsSync(script)) errors.push('termfetch script missing');
  if (!fs.existsSync(shim))   errors.push('bin/termfetch.js shim missing');
  if (!pkg.version)            errors.push('package.json missing version');
  if (!pkg.license)            errors.push('package.json missing license');
  if (!pkg.bin)                errors.push('package.json missing bin field');

  // Verify shim is not empty
  const shimSize = fs.statSync(shim).size;
  if (shimSize < 100) errors.push('bin/termfetch.js looks truncated (' + shimSize + ' bytes)');

  // Verify script starts with a bash shebang
  const firstLine = fs.readFileSync(script, 'utf8').split('\n')[0];
  if (!firstLine.includes('bash')) errors.push('termfetch script does not start with a bash shebang');

  if (errors.length > 0) {
    console.error('prepublishOnly checks failed:');
    errors.forEach(e => console.error('  ✗ ' + e));
    process.exit(1);
  }
  console.log('prepublishOnly: all checks passed ✓');
  process.exit(0);
}

// ── postinstall platform warning ──────────────────────────────
// Never exit non-zero here: a failing postinstall rolls back the install
// for every user on every platform, including CI.

if (platform === 'win32') {
  console.warn(
    '\n⚠  termfetch: Windows is not supported.\n' +
    '   termfetch is a Bash script. It will not run in cmd.exe or PowerShell.\n' +
    '   Use WSL (Windows Subsystem for Linux) instead:\n' +
    '   https://docs.microsoft.com/en-us/windows/wsl/install\n'
  );
  // Exit 0 intentionally — don't break `npm install` on Windows
  process.exit(0);
}

// Make the bundled script executable on install
const script = path.join(root, 'termfetch');
try {
  if (fs.existsSync(script)) fs.chmodSync(script, 0o755);
} catch (_) {
  // Non-fatal; the bin shim also does chmod at runtime
}

// Termux-specific welcome hint
if (process.env.TERMUX_VERSION || fs.existsSync('/data/data/com.termux')) {
  console.log(
    '\n✓  termfetch installed!\n' +
    '   Run:  termfetch\n' +
    '   Tip:  For battery, Wi-Fi and notifications: pkg install termux-api jq\n'
  );
} else {
  console.log('\n✓  termfetch installed! Run: termfetch\n');
}
