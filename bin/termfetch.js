#!/usr/bin/env node
'use strict';

const { spawnSync } = require('child_process');
const path = require('path');
const fs = require('fs');
const os = require('os');

// ── platform guard ───────────────────────────────────────────
if (os.platform() === 'win32') {
  console.error(
    'termfetch: Windows is not supported.\n' +
    'termfetch is a Bash script. Use WSL (Windows Subsystem for Linux) instead:\n' +
    '  https://docs.microsoft.com/en-us/windows/wsl/install'
  );
  process.exit(1);
}

// ── locate the bundled script ────────────────────────────────
const script = path.join(__dirname, '..', 'termfetch');

if (!fs.existsSync(script)) {
  console.error('termfetch: bundled script not found at ' + script);
  console.error('Try reinstalling: npm install -g @shaonkabir8/termfetch');
  process.exit(1);
}

// ── ensure it is executable ──────────────────────────────────
try {
  fs.chmodSync(script, 0o755);
} catch (_) {
  // chmod may fail in read-only environments; spawn will tell us
}

// ── find bash ────────────────────────────────────────────────
function findBash() {
  // Termux puts bash in $PREFIX/bin; standard Linux/macOS in /bin or /usr/bin
  const candidates = [
    process.env.SHELL,            // user's current shell, if it is bash
    '/data/data/com.termux/files/usr/bin/bash', // Termux explicit path
    '/bin/bash',
    '/usr/bin/bash',
    '/usr/local/bin/bash',
  ].filter(Boolean);

  for (const candidate of candidates) {
    if (candidate.endsWith('bash') && fs.existsSync(candidate)) {
      return candidate;
    }
  }

  // Last resort: let the OS find bash on PATH
  return 'bash';
}

// ── run ──────────────────────────────────────────────────────
const bash = findBash();
const result = spawnSync(bash, [script, ...process.argv.slice(2)], {
  stdio: 'inherit',
  env: process.env,
});

if (result.error) {
  if (result.error.code === 'ENOENT') {
    console.error('termfetch: bash not found.\nInstall bash and try again.');
  } else {
    console.error('termfetch: failed to start: ' + result.error.message);
  }
  process.exit(1);
}

process.exit(result.status ?? 0);
