---
name: codex-initial-setup
description: Reproduce the user's preferred initial Codex setup by installing selected skills and plugins and applying global coding instructions. Use when the user asks to set up a new computer, install the initial configuration, or apply the same Codex setup.
metadata:
  short-description: Codex initial configuration installer
---

# Codex Initial Setup

This skill reproduces a selected initial Codex configuration on a clean machine.

## Scope

- Install the skills listed in [references/manifest.md](references/manifest.md).
- Install the plugins listed in the same manifest.
- Apply the global behavioral instructions in [references/global-instructions.md](references/global-instructions.md).
- Do not install unrelated skills or plugins, and do not change unrelated Codex configuration.

## Workflow

1. Read [references/manifest.md](references/manifest.md) before installing anything.
2. Confirm that the target machine has `git`, `python`, and Codex CLI available.
3. Install each listed skill using its exact repository and path.
4. Install each listed plugin from the official Codex marketplace or a configured local marketplace equivalent.
5. Merge the global instructions into `$CODEX_HOME/AGENTS.md` (default `~/.codex/AGENTS.md`) without deleting existing content.
6. Validate that every installed skill directory contains `SKILL.md`.
7. Report installed, already-present, and failed items separately.

If an installation source is unavailable, continue with the remaining items and report the failure. Do not substitute an unrelated package silently.

## Windows Note

The provided helper script is optional and supports Windows PowerShell. On other systems, follow the manifest manually or adapt the script. Do not run destructive cleanup commands.
