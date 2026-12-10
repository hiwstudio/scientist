# Scaffold a new Scientist project. Usage: .\new-project.ps1 <kebab-case-name>
# Creates projects/<name>/ and copies every template from templates/ into it.
# PowerShell counterpart of new-project.sh — keep the two in sync.
param([string]$Name)

$ErrorActionPreference = 'Stop'

if (-not $Name) {
    Write-Host "Usage: .\new-project.ps1 <kebab-case-name>"
    exit 1
}

$dest = Join-Path $PSScriptRoot "projects\$Name"

if (Test-Path $dest) {
    Write-Host "Project '$Name' already exists at $dest"
    exit 1
}

New-Item -ItemType Directory -Path $dest | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'templates\*.md') -Destination $dest

Write-Host "Created project: projects/$Name/"
Write-Host "Now fill in 01-research-brief.md and run the loop per SCIENTIST.md."
