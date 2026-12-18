<#
.SYNOPSIS
PowerShell runner for standalone skill repository pmg-competitive-feature-matrix.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pmg-competitive-feature-matrix'
)

$ErrorActionPreference = 'Stop'
$SkillId = '264'
$SkillSlug = 'pmg-competitive-feature-matrix'
$RepoUrl = 'https://github.com/vbc-official/pmg-competitive-feature-matrix.git'

$RequiredInputs = @(
    @{ Field = 'Competitor Set (2-5 Players)'; Detail = 'Direct rivals, legacy incumbents, or DIY alternatives (e.g., spreadsheets) relevant to target buyers.' },
    @{ Field = 'Core Evaluation Workflows'; Detail = 'The 5 to 8 critical jobs-to-be-done or buyer evaluation criteria to benchmark.' },
    @{ Field = 'Evidence Sources'; Detail = 'Sandbox trials, public documentation, pricing pages, G2/Capterra reviews, and win/loss deal notes.' },
    @{ Field = 'Strategic Goal'; Detail = 'Whether the teardown drives roadmap prioritization, sales battlecards, or repositioning.' }
)
$Checklist = @(
    'Weighted competitive capability matrix (0-3 scale) with date-stamped evidence notes.',
    'Pricing and packaging comparison across comparable customer tiers.',
    'Strategic classification of gaps into Match, Leapfrog, or Intentional Ignore.',
    'Concise 1-page Sales/CS battlecard summarizing win themes and objection handling.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Objective Competitive Teardowns and Capability Gap Matrices'
            Category = 'Product Management & Agile'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
