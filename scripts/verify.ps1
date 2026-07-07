param(
  [string]$Platform = "windows",
  [string]$LockFile = "$PSScriptRoot\..\tools.lock.json",
  [string]$OutDir = "$PSScriptRoot\..\downloads"
)

$ErrorActionPreference = "Stop"

$lock = Get-Content -LiteralPath $LockFile -Raw | ConvertFrom-Json
$failed = @()

foreach ($tool in $lock.tools) {
  if ($null -eq $tool.release -or $null -eq $tool.release.assets) {
    continue
  }

  foreach ($asset in $tool.release.assets) {
    if ($asset.platform -ne $Platform) {
      continue
    }

    $path = Join-Path (Join-Path $OutDir $tool.id) $asset.name
    if (!(Test-Path -LiteralPath $path)) {
      $failed += "missing: $path"
      continue
    }

    $actual = (Get-FileHash -Algorithm SHA256 -LiteralPath $path).Hash.ToLowerInvariant()
    if ($actual -ne $asset.sha256) {
      $failed += "sha256 mismatch: $path expected=$($asset.sha256) actual=$actual"
      continue
    }

    Write-Host "ok $($tool.id) $($asset.name)"
  }
}

if ($failed.Count -gt 0) {
  $failed | ForEach-Object { Write-Error $_ }
  exit 1
}

Write-Host "all downloaded assets verified"

