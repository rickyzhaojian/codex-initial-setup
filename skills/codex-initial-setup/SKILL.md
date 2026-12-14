---
name: codex-initial-setup
description: Reproduce the user's preferred initial Codex setup by installing selected skills and plugins and applying global coding instructions. Use when the user asks to set up a new computer, install the initial configuration, or apply the same Codex setup.
metadata:
  short-description: Codex initial configuration installer
---

# Codex Initial Setup

This skill reproduces a selected initial Codex configuration on a clean machine.

## Scope

- Verify or install the runtime prerequisites listed in [references/runtime-prerequisites.md](references/runtime-prerequisites.md).
- Install the skills listed in [references/manifest.md](references/manifest.md).
- Install the plugins listed in the same manifest.
- Apply the global behavioral instructions in [references/global-instructions.md](references/global-instructions.md).
- Do not install unrelated skills or plugins, and do not change unrelated Codex configuration.

## Workflow

1. Read [references/runtime-prerequisites.md](references/runtime-prerequisites.md) and [references/manifest.md](references/manifest.md) before installing anything.
2. Check whether `Obsidian`, `Python`, `Node.js`, and `Git` are already installed; do not reinstall working versions.
3. Install missing runtime prerequisites using the appropriate package manager for the operating system.
4. Install each listed skill using its exact repository and path.
5. Install each listed plugin from the official Codex marketplace or a configured local marketplace equivalent.
6. Merge the global instructions into `$CODEX_HOME/AGENTS.md` (default `~/.codex/AGENTS.md`) without deleting existing content.
7. Validate that every installed skill directory contains `SKILL.md`.
8. Report installed, already-present, and failed items separately.

If an installation source is unavailable, continue with the remaining items and report the failure. Do not substitute an unrelated package silently.

## Windows Note

The provided helper scripts are optional and support Windows PowerShell. On other systems, follow the reference documents manually or adapt the scripts. Do not run destructive cleanup commands.
