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
foreach ($species in $json.species) {
    foreach ($image in @($species.images)) {
        if ($image -and -not (Test-Path -LiteralPath (Join-Path $root $image))) {
            $missing.Add("$($species.name): $image")
        }
    }
}

if ($missing.Count -gt 0) {
    Write-Error ("Missing catalog images:`n" + ($missing -join "`n"))
    exit 2
}

Write-Output "Catalog validation passed: $($json.species.Count) species, all local images present."
