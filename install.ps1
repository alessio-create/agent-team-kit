# Installs Agent Team Kit into ~/.claude. Never overwrites a file you already have.
# Usage: .\install.ps1                   (asks which pack)
#        .\install.ps1 -Pack marketing   (marketing, content or both)
param([string]$Pack)
$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
$dst = Join-Path $env:USERPROFILE '.claude'

$shared    = 'fact-checker', 'coach'
$marketing = 'research-lead', 'strategy-lead', 'seo-lead', 'ads-lead', 'copywriter', 'email-writer',
             'website-lead', 'landing-page-lead', 'designer', 'design-critic'
$content   = 'news-scout', 'content-writer', 'content-designer', 'publisher', 'content-analyst'

if (-not $Pack) { $Pack = Read-Host 'Which pack? marketing, content or both' }
switch ($Pack.Trim().ToLower()) {
    'marketing' { $agents = $marketing + $shared;            $skills = @('deliver') }
    'content'   { $agents = $content + $shared;              $skills = @('content-week') }
    'both'      { $agents = $marketing + $content + $shared; $skills = @('deliver', 'content-week') }
    default     { Write-Host "Unknown pack '$Pack'. Use marketing, content or both."; exit 1 }
}

# Pairs of (source in this repo, target under ~/.claude)
$pairs = @()
foreach ($a in $agents) {
    $pairs += , @("agents/$a.md", "agents/$a.md")
    $pairs += , @("lessons/$a.md", "lessons/$a.md")
}
foreach ($s in $skills) { $pairs += , @("skills/$s/SKILL.md", "skills/$s/SKILL.md") }
foreach ($t in Get-ChildItem -File (Join-Path $src 'templates')) {
    $pairs += , @("templates/$($t.Name)", "agent-team-kit/templates/$($t.Name)")
}

$added = 0; $skipped = 0
foreach ($p in $pairs) {
    $from = Join-Path $src $p[0]
    $to = Join-Path $dst $p[1]
    if (Test-Path $to) { Write-Host "skip   $to (exists)"; $skipped++; continue }
    New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
    Copy-Item $from $to
    Write-Host "added  $to"
    $added++
}

Write-Host ""
Write-Host "Done: $added added, $skipped skipped (already there, left untouched). Pack: $Pack."
if ($skipped -gt 0) { Write-Host "A skipped agent keeps YOUR version. Compare it with agents/ in this folder if you want the kit's." }
Write-Host "Restart Claude Code, then try /deliver or /content-week. See README.md for the quick start."
