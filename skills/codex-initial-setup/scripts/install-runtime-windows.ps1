param(
    [string]$PreferredPythonVersion = '3.12'
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw 'winget is required. Install App Installer, then rerun this script.'
}

function Test-Command {
    param([string]$Name)
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

$packages = @(
    @{ Id = 'Git.Git'; Command = 'git'; Name = 'Git' },
    @{ Id = "Python.Python.$PreferredPythonVersion"; Command = 'python'; Name = "Python $PreferredPythonVersion" },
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

Write-Host 'Runtime prerequisite installation complete. Reopen the terminal before verifying versions.'
