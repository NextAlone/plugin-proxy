# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

Oh My Fish (omf) plugin that sets HTTP/HTTPS/FTP/ALL proxy environment variables (both uppercase and lowercase) for Fish shell. Supports optional authentication with macOS Keychain integration.

## Architecture

Three fish functions, no build/test/lint system:

- `functions/proxy.fish` — Main entry. Reads `proxy_host`, `proxy_auth`, `proxy_user` variables. On macOS with auth, retrieves password from Keychain via `security find-internet-password`; otherwise prompts. Delegates to `__proxy.set`.
- `functions/noproxy.fish` — Clears all proxy env vars via `__proxy.set -e`.
- `functions/__proxy.set.fish` — Internal helper. Sets or erases 8 env vars (`http_proxy`/`HTTP_PROXY`, `https_proxy`/`HTTPS_PROXY`, `ftp_proxy`/`FTP_PROXY`, `all_proxy`/`ALL_PROXY`) as universal exports (`set -Ux`).
- `uninstall.fish` — Cleanup script: erases env vars and removes functions.

## Key Details

- Variables are set as **universal exports** (`set -Ux`), persisting across sessions.
- Password is URL-encoded via `string escape --style=url`.
- Configuration vars (`proxy_host`, `proxy_auth`, `proxy_user`) are expected in `$OMF_CONFIG/before.init.fish`.
- The deleted `conf.d/plugin-proxy.fish` (see git status) previously handled auto-init; current design requires manual `proxy` invocation when auth is enabled.
