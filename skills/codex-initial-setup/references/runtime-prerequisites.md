# Runtime Prerequisites

These tools support the skill workflows, document processing, browser automation, and Git-based skill installation.

| Tool | Purpose | Verification |
|---|---|---|
| Obsidian | Markdown knowledge base and notes workflow | `obsidian --version`, or a standard installation location |
| Python | Skill installer, document scripts, and automation helpers | `python --version` |
| Node.js | JavaScript tooling, browser tooling, and plugin workflows | `node --version` |
| Git | Fetching skills and version control | `git --version` |

## Windows

Preferred installation order:

1. `winget install --id Git.Git -e --source winget`
2. `winget install --id Python.Python.3.12 -e --source winget`
3. `winget install --id OpenJS.NodeJS.LTS -e --source winget`
4. `winget install --id Obsidian.Obsidian -e --source winget`

After installation, reopen the terminal before verifying commands.

## macOS

```sh
xcode-select --install
brew install git python@3.12 node obsidian
```

## Linux

Use the distribution package manager for `git`, `python3`, and `nodejs`. For Obsidian, follow the official Obsidian Linux installation documentation. If a package is already available, use the existing version rather than adding a second package manager.

## Constraints

- Do not downgrade an existing working installation.
- Do not remove or replace an existing package manager without asking.
- Use `winget` on Windows when available; otherwise ask before using another installer.
