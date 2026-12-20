$ErrorActionPreference = "Stop"

$Root = (Resolve-Path "$PSScriptRoot\..\..").Path
$Dist = Join-Path $Root "dist"
$Version = (Get-Content (Join-Path $Root "VERSION") -Raw).Trim()

if ($Version -notmatch '^\d+\.\d+\.\d+$') {
    throw "Invalid version: $Version"
}

$Archive = Join-Path $Dist "board-of-directors-$Version.zip"
$Output = Join-Path $Dist "Board-of-Directors-$Version-x64.msi"

$Temp = Join-Path ([System.IO.Path]::GetTempPath()) (
    "BoardOfDirectors-" + [guid]::NewGuid().ToString("N")
)

Push-Location $Root

try {
    python scripts/package_release.py

    if ($LASTEXITCODE -ne 0) {
        throw "Release packaging failed."
    }

    if (-not (Test-Path $Archive)) {
        throw "Release archive not found: $Archive"
    }

    New-Item -ItemType Directory -Path $Temp | Out-Null

    Expand-Archive -LiteralPath $Archive -DestinationPath $Temp

    $Payload = Join-Path $Temp "board-of-directors"

    $Required = @(
        ".agents",
        ".claude",
        ".opencode",
        "LICENSE",
        "THIRD_PARTY_NOTICES.md",
        "VERSION"
    )

    foreach ($Entry in $Required) {
        if (-not (Test-Path (Join-Path $Payload $Entry))) {
            throw "Required package entry missing: $Entry"
        }
    }

    $WixFile = Join-Path $PSScriptRoot "BoardOfDirectors.wxs"

    & wix build $WixFile `
        -arch x64 `
        -d "ProductVersion=$Version" `
        -d "PayloadDir=$Payload" `
        -o $Output

    if ($LASTEXITCODE -ne 0) {
        throw "WiX build failed."
    }

    if (-not (Test-Path $Output)) {
        throw "MSI installer was not created."
    }

    Write-Host "Installer created successfully:"
    Write-Host $Output
}
finally {
    Pop-Location

    if (Test-Path $Temp) {
        Remove-Item -LiteralPath $Temp -Recurse -Force
    }
}
