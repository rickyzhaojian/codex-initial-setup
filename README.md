# Codex Initial Setup

A reproducible Codex configuration package containing the selected skills, plugins, and global behavioral instructions used on the original machine.

## What This Installs

### Runtime Prerequisites

Installs or verifies:

- `Obsidian`
- `Python` 3.12
- `Node.js` LTS
- `Git`

See [`skills/codex-initial-setup/references/runtime-prerequisites.md`](skills/codex-initial-setup/references/runtime-prerequisites.md).

### Skills

The manifest includes 45 skills:

- Engineering and workflow: `ask-matt`, `using-superpowers`, `karpathy-guidelines`, `ponytail`, `gstack`, `thinking-out-loud`, `find-skills`, `grill-me`, `grill-with-docs`, `improve-codebase-architecture`, `tdd`, `setup-matt-pocock-skills`, `handoff`, and `triage`.
- Anthropic official skills: document, presentation, spreadsheet, PDF, frontend design, MCP, and related productivity skills.
- Design: `frontend-design`, `ui-ux-pro-max`, and Figma-related plugin skills.
- Browser and automation: `core` and `playwright-skill`.
- Content and efficiency: `cangjie-skill` and `caveman`.
- Code intelligence: `code-review-graph`.
- Global monitoring: `world-brief`, `country-briefing`, `conflict-pulse`, `hazard-watch`, `market-snapshot`, and `chokepoint-check`.

The exact source repository and path for each skill is listed in [`skills/codex-initial-setup/references/manifest.md`](skills/codex-initial-setup/references/manifest.md).

### Plugins

Recommended Codex plugins:

`documents`, `presentations`, `spreadsheets`, `pdf`, `template-creator`, `github`, `figma`, `build-web-apps`, `remotion`, and `hyperframes`.

`Chrome` and `Computer Use` are built into Codex Desktop where supported.

### Global Instructions

Applies four coding behavioral rules:

1. Think before coding.
2. Simplicity first.
3. Surgical changes.
4. Goal-driven execution.

Full text is in [`skills/codex-initial-setup/references/global-instructions.md`](skills/codex-initial-setup/references/global-instructions.md).

## Install

### 0. Install runtime prerequisites on Windows

```powershell
powershell -ExecutionPolicy Bypass -File .\skills\codex-initial-setup\scripts\install-runtime-windows.ps1
```

The script uses `winget` and skips tools that are already available.

### 1. Install the skill

```powershell
git clone https://github.com/YOUR_GITHUB_USERNAME/codex-initial-setup.git
Copy-Item -Recurse .\codex-initial-setup\skills\codex-initial-setup "$HOME\.codex\skills\codex-initial-setup"
``+

### 2. Optional automated installation on Windows

```powershell
python "$HOME\.codex\skills\.system\skill-installer\scripts\install-skill-from-github.py" --repo YOUR_GITHUB_USERNAME/codex-initial-setup --path skills/codex-initial-setup
powershell -ExecutionPolicy Bypass -File "$HOME\.codex\skills\codex-initial-setup\scripts\install-windows.ps1"
```

The script installs the listed skills and appends the global instructions. Add `-InstallRuntimePrerequisites` to also install Obsidian, Python, Node.js, and Git. Plugin installation remains manual because plugin marketplaces and authentication can vary by machine.

### 3. Install plugins

```powershell
codex plugin add documents
codex plugin add presentations
codex plugin add spreadsheets
codex plugin add pdf
codex plugin add template-creator
codex plugin add github
codex plugin add figma
codex plugin add build-web-apps
codex plugin add remotion
codex plugin add hyperframes
```

If a plugin is not in a configured marketplace, open the Codex plugin panel and install it from the available official marketplace.

## Validate

Ask Codex:

```text
List the installed skills and plugins, then verify that codex-initial-setup is installed.
```

Expected:

- `codex-initial-setup` appears in skills.
- The listed skills are present.
- The listed plugins appear as installed and enabled.

## Notes

- The package does not include secrets, local API keys, OAuth tokens, or machine-specific model configuration.
- The installation script is Windows PowerShell. Other systems should use the manifest.
