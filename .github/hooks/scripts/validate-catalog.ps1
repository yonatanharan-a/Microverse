param()

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
$jsonPath = Join-Path $root 'species.json'

if (-not (Test-Path -LiteralPath $jsonPath)) {
    Write-Error "species.json not found: $jsonPath"
    exit 1
}

try {
    $json = Get-Content -Raw -Encoding UTF8 -LiteralPath $jsonPath | ConvertFrom-Json
} catch {
    Write-Error "species.json is invalid JSON: $($_.Exception.Message)"
    exit 2
}

$missing = [System.Collections.Generic.List[string]]::new()
$policyText = [System.Collections.Generic.List[string]]::new()
foreach ($species in $json.species) {
    foreach ($image in @($species.images)) {
        if ($image -and -not (Test-Path -LiteralPath (Join-Path $root $image))) {
            $missing.Add("$($species.name): $image")
        }
    }

    foreach ($field in @('description', 'care', 'notes')) {
        $text = [string]$species.$field
        if ($text -match '(?i)availability|available|unavailable|in stock|out of stock|store|shop|buy|purchase|sell|price|order|זמינות|זמין|זמינה|זמינים|מכירה|לקנייה|חנות|מלאי|מחיר') {
            $policyText.Add("$($species.name): $field")
        }
    }
}

if ($missing.Count -gt 0) {
    Write-Error ("Missing catalog images:`n" + ($missing -join "`n"))
    exit 2
}

if ($policyText.Count -gt 0) {
    Write-Error ("Remove visible status/store wording from:`n" + ($policyText -join "`n") + "`nKeep the orange dot as the only marker.")
    exit 2
}

$scriptPath = Join-Path $root 'script.js'
$scriptText = Get-Content -Raw -Encoding UTF8 -LiteralPath $scriptPath
if ($scriptText -notmatch 'status-dot' -or $scriptText -notmatch 'Coming Soon.*Not Available|Not Available.*Coming Soon') {
    Write-Error "Orange dot marker or status-dot renderer is missing."
    exit 2
}

Write-Output "Catalog validation passed: $($json.species.Count) species, all local images present, and no status/store wording detected."
