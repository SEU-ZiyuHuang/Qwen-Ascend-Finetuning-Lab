[CmdletBinding()]
param(
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $repoRoot

function Invoke-Git {
    param(
        [Parameter(Mandatory = $true)]
        [string[]]$Arguments
    )

    & git @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "git $($Arguments -join ' ') failed with exit code $LASTEXITCODE."
    }
}

if (-not (Test-Path -LiteralPath (Join-Path $repoRoot ".git"))) {
    throw "The current directory is not a Git repository."
}

$branch = (& git branch --show-current).Trim()
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($branch)) {
    throw "The repository is in detached HEAD state; refusing to push."
}

$cached = @(& git diff --cached --name-only)
if ($LASTEXITCODE -ne 0) {
    throw "Could not inspect staged changes."
}
if ($cached.Count -gt 0) {
    throw "The index already contains staged changes. Handle them before syncing this lesson."
}

$dailyDir = Join-Path $repoRoot "daily"
$latestDaily = Get-ChildItem -LiteralPath $dailyDir -Filter "*.md" -File |
    Where-Object { $_.Name -ne "README.md" } |
    Sort-Object LastWriteTime -Descending |
    Select-Object -First 1

if ($null -eq $latestDaily) {
    throw "No lesson record was found in daily/."
}

$dailyContent = Get-Content -LiteralPath $latestDaily.FullName -Raw -Encoding UTF8
$completedPattern = '(?m)^\s*(Status|\u72B6\u6001)\s*[:\uFF1A]\s*(completed|stopped|\u5DF2\u5B8C\u6210|\u5B8C\u6210|\u660E\u786E\u505C\u6B62)\b'
if ($dailyContent -notmatch $completedPattern) {
    throw "The latest lesson record is not marked completed or stopped: $($latestDaily.Name)"
}

$statusLines = @(& git status --porcelain=v1)
if ($LASTEXITCODE -ne 0) {
    throw "Could not inspect the working tree."
}

$allowedPrefixes = @(
    "daily/",
    "exercises/",
    "experiments/",
    "notes/"
)
$lessonPaths = New-Object System.Collections.Generic.List[string]
$unexpected = New-Object System.Collections.Generic.List[string]

foreach ($line in $statusLines) {
    if ([string]::IsNullOrWhiteSpace($line)) {
        continue
    }

    if ($line.Length -lt 4) {
        $unexpected.Add($line)
        continue
    }

    $path = $line.Substring(3).Trim()
    if ($path -match ' -> ') {
        $unexpected.Add($path)
        continue
    }

    $normalizedPath = $path.Replace('\', '/')
    $isAllowed = $normalizedPath -eq "PROGRESS.md" -or
        ($allowedPrefixes | Where-Object { $normalizedPath.StartsWith($_) }).Count -gt 0

    if ($isAllowed) {
        $lessonPaths.Add($path)
    }
    else {
        $unexpected.Add($path)
    }
}

if ($unexpected.Count -gt 0) {
    throw "Found changes outside the lesson sync scope: $($unexpected -join ', '). Handle them separately; nothing was staged."
}

if ($lessonPaths.Count -eq 0) {
    throw "No lesson changes were found to sync."
}

Write-Host "Lesson record: $($latestDaily.Name)"
Write-Host "Target branch: $branch"
Write-Host "Files to sync:"
$lessonPaths | ForEach-Object { Write-Host "  $_" }

if ($DryRun) {
    Write-Host "DryRun: nothing was staged, committed, or pushed."
    exit 0
}

$addArguments = @("add", "--") + $lessonPaths.ToArray()
Invoke-Git -Arguments $addArguments

$commitMessage = "docs: sync $($latestDaily.BaseName)"
Invoke-Git -Arguments @("commit", "-m", $commitMessage)
Invoke-Git -Arguments @("push", "-u", "origin", $branch)

Write-Host "Lesson record pushed to origin/$branch."
