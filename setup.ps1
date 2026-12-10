[CmdletBinding()]
param(
    [switch]$Link
)

$ErrorActionPreference = 'Stop'

$KitRoot = Split-Path -Parent $MyInvocation.MyCommand.Definition
$UserHome = $HOME
if (-not $UserHome) {
    $UserHome = $env:USERPROFILE
}

$GeminiDir = Join-Path $UserHome '.gemini'
$TargetGeminiMd = Join-Path $GeminiDir 'GEMINI.md'
$TargetSkillsDir = Join-Path $GeminiDir 'antigravity\skills'

$SourceGeminiMd = Join-Path $KitRoot 'GEMINI.md'
$SourceSkillsDir = Join-Path $KitRoot 'skills'

if (-not (Test-Path -LiteralPath $SourceGeminiMd)) {
    throw "Missing source file: $SourceGeminiMd"
}
if (-not (Test-Path -LiteralPath $SourceSkillsDir)) {
    throw "Missing source directory: $SourceSkillsDir"
}

# Create missing target directories automatically
New-Item -ItemType Directory -Path $GeminiDir -Force | Out-Null
New-Item -ItemType Directory -Path $TargetSkillsDir -Force | Out-Null

# Safely back up existing GEMINI.md if it exists and is not identical
if (Test-Path -LiteralPath $TargetGeminiMd) {
    $ExistingItem = Get-Item -LiteralPath $TargetGeminiMd -Force
    $IsLink = [bool]($ExistingItem.Attributes -band [IO.FileAttributes]::ReparsePoint)
    if (-not $IsLink) {
        $SrcHash = (Get-FileHash -LiteralPath $SourceGeminiMd -Algorithm SHA256).Hash
        $DstHash = (Get-FileHash -LiteralPath $TargetGeminiMd -Algorithm SHA256).Hash
        if ($SrcHash -ne $DstHash) {
            $BackupPath = "$TargetGeminiMd.bak"
            Copy-Item -LiteralPath $TargetGeminiMd -Destination $BackupPath -Force
            Write-Host "[Backup] Existing GEMINI.md backed up to: $BackupPath"
        }
    }
}

# Install GEMINI.md
$InstalledGemini = $false
if ($Link) {
    try {
        if (Test-Path -LiteralPath $TargetGeminiMd) {
            Remove-Item -LiteralPath $TargetGeminiMd -Force
        }
        New-Item -ItemType SymbolicLink -Path $TargetGeminiMd -Target $SourceGeminiMd -Force | Out-Null
        Write-Host "[Linked] $TargetGeminiMd -> $SourceGeminiMd"
        $InstalledGemini = $true
    } catch {
        Write-Warning "Symbolic link requires Developer Mode or Administrator privileges; falling back to safe copy."
    }
}

if (-not $InstalledGemini) {
    Copy-Item -LiteralPath $SourceGeminiMd -Destination $TargetGeminiMd -Force
    Write-Host "[Copied] $SourceGeminiMd -> $TargetGeminiMd"
}

# Install each skill folder under skills/*
$SkillFolders = Get-ChildItem -LiteralPath $SourceSkillsDir -Directory
foreach ($Skill in $SkillFolders) {
    $DestSkillPath = Join-Path $TargetSkillsDir $Skill.Name

    if ($Link) {
        if (Test-Path -LiteralPath $DestSkillPath) {
            $ExistingSkill = Get-Item -LiteralPath $DestSkillPath -Force
            if ($ExistingSkill.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                $ExistingSkill.Delete()
            } else {
                Remove-Item -LiteralPath $DestSkillPath -Recurse -Force
            }
        }
        New-Item -ItemType Junction -Path $DestSkillPath -Target $Skill.FullName | Out-Null
        Write-Host "[Linked] $DestSkillPath -> $($Skill.FullName)"
    } else {
        New-Item -ItemType Directory -Path $DestSkillPath -Force | Out-Null
        Copy-Item -Path (Join-Path $Skill.FullName '*') -Destination $DestSkillPath -Recurse -Force
        Write-Host "[Copied] $($Skill.Name) -> $DestSkillPath"
    }
}

Write-Host ""
Write-Host "Antigravity GAS Kit installation completed successfully."
