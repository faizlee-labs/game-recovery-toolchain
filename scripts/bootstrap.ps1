param(
  [string]$Platform = "windows",
  [string]$LockFile = "$PSScriptRoot\..\tools.lock.json",
  [string]$OutDir = "$PSScriptRoot\..\downloads"
)

$ErrorActionPreference = "Stop"

$lock = Get-Content -LiteralPath $LockFile -Raw | ConvertFrom-Json
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

foreach ($tool in $lock.tools) {
  if ($null -eq $tool.release -or $null -eq $tool.release.assets) {
    Write-Host "skip $($tool.id): no release asset"
    continue
  }

  foreach ($asset in $tool.release.assets) {
    if ($asset.platform -ne $Platform) {
      continue
    }

    $targetDir = Join-Path $OutDir $tool.id
    New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
    $target = Join-Path $targetDir $asset.name

    if (Test-Path -LiteralPath $target) {
      Write-Host "exists $target"
      continue
    }

    Write-Host "download $($tool.id) $($asset.name)"
    Invoke-WebRequest -Uri $asset.url -OutFile $target
  }
}

Write-Host "downloads written to $OutDir"

