param(
    [string]$CodexHome = "$HOME\.codex",
    [switch]$InstallRuntimePrerequisites
)

$ErrorActionPreference = 'Stop'

function Test-Command {
    param([string]$Name)
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

if ($InstallRuntimePrerequisites) {
    if (-not (Test-Command winget)) {
        throw 'winget is required for runtime prerequisite installation.'
    }

    $packages = @(
        @{ Id = 'Git.Git'; Command = 'git'; Name = 'Git' },
        @{ Id = 'Python.Python.3.12'; Command = 'python'; Name = 'Python 3.12' },
        @{ Id = 'OpenJS.NodeJS.LTS'; Command = 'node'; Name = 'Node.js LTS' },
        @{ Id = 'Obsidian.Obsidian'; Command = 'obsidian'; Name = 'Obsidian' }
    )

    foreach ($package in $packages) {
        if (Test-Command $package.Command) {
            Write-Host "$($package.Name) is already available."
        } else {
            Write-Host "Installing $($package.Name)..."
            winget install --id $package.Id -e --source winget
        }
    }
}
$skillsRoot = Join-Path $CodexHome 'skills'
$installer = Join-Path $skillsRoot '.system\skill-installer\scripts\install-skill-from-github.py'

if (-not (Test-Path $installer)) {
    throw "Skill installer not found: $installer"
}

$skills = @(
    @{ Repository = 'mattpocock/skills'; Path = 'skills/engineering/ask-matt' },
    @{ Repository = 'obra/superpowers'; Path = 'skills/using-superpowers' },
    @{ Repository = 'multica-ai/andrej-karpathy-skills'; Path = 'skills/karpathy-guidelines' },
    @{ Repository = 'DietrichGebert/ponytail'; Path = 'skills/ponytail' },
    @{ Repository = 'nextlevelbuilder/ui-ux-pro-max-skill'; Path = '.claude/skills/ui-ux-pro-max' },
    @{ Repository = 'Shubhamsaboo/awesome-llm-apps'; Path = 'agent_skills/thinking-out-loud' },
    @{ Repository = 'garrytan/gstack'; Path = 'SKILL.md' },
    @{ Repository = 'kangarooking/cangjie-skill'; Path = 'SKILL.md' },
    @{ Repository = 'vercel-labs/skills'; Path = 'skills/find-skills' },
    @{ Repository = 'mattpocock/skills'; Path = 'skills/productivity/grill-me' },
    @{ Repository = 'mattpocock/skills'; Path = 'skills/engineering/grill-with-docs' },
    @{ Repository = 'mattpocock/skills'; Path = 'skills/engineering/improve-codebase-architecture' },
    @{ Repository = 'vercel-labs/agent-browser'; Path = 'skill-data/core' },
    @{ Repository = 'mattpocock/skills'; Path = 'skills/engineering/tdd' },
    @{ Repository = 'mattpocock/skills'; Path = 'skills/engineering/setup-matt-pocock-skills' },
    @{ Repository = 'mattpocock/skills'; Path = 'skills/productivity/handoff' },
    @{ Repository = 'mattpocock/skills'; Path = 'skills/engineering/triage' },
    @{ Repository = 'JuliusBrussee/caveman'; Path = 'skills/caveman' },
    @{ Repository = 'lackeyjb/playwright-skill'; Path = 'skills/playwright-skill' },
    @{ Repository = 'tirth8205/code-review-graph'; Path = 'code_review_graph/assets/code-review-graph' },
    @{ Repository = 'koala73/worldmonitor'; Path = 'antigravity-plugin/skills/world-brief' },
    @{ Repository = 'koala73/worldmonitor'; Path = 'antigravity-plugin/skills/country-briefing' },
    @{ Repository = 'koala73/worldmonitor'; Path = 'antigravity-plugin/skills/conflict-pulse' },
    @{ Repository = 'koala73/worldmonitor'; Path = 'antigravity-plugin/skills/hazard-watch' },
    @{ Repository = 'koala73/worldmonitor'; Path = 'antigravity-plugin/skills/market-snapshot' },
    @{ Repository = 'koala73/worldmonitor'; Path = 'antigravity-plugin/skills/chokepoint-check' }
)

$anthropicSkills = @(
    'academy-guide', 'algorithmic-art', 'brand-guidelines', 'canvas-design', 'claude-api',
    'discernment-nudge', 'doc-coauthoring', 'docx', 'frontend-design', 'internal-comms',
    'mcp-builder', 'pdf', 'pptx', 'skill-creator', 'slack-gif-creator', 'theme-factory',
    'web-artifacts-builder', 'webapp-testing', 'xlsx'
)

foreach ($name in $anthropicSkills) {
    $skills += @{ Repository = 'anthropics/skills'; Path = "skills/$name" }
}

foreach ($skill in $skills) {
    Write-Host "Installing $($skill.Path) from $($skill.Repository)"
    python $installer --repo $skill.Repository --path $skill.Path --ref main
}

$agentsPath = Join-Path $CodexHome 'AGENTS.md'
$instructionsPath = Join-Path $PSScriptRoot '..\references\global-instructions.md'
if (Test-Path $agentsPath) {
    Add-Content -LiteralPath $agentsPath -Value "`n"
}
Add-Content -LiteralPath $agentsPath -Value (Get-Content -LiteralPath $instructionsPath -Raw)

Write-Host "Installed skills and updated $agentsPath."
Write-Host 'Install plugins separately with: codex plugin add <plugin>'
