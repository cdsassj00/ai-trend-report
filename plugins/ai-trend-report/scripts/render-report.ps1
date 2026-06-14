param(
  [Parameter(Mandatory = $true)]
  [string]$HtmlPath,

  [Parameter(Mandatory = $true)]
  [string]$PdfPath
)

$ErrorActionPreference = "Stop"

$resolvedHtml = (Resolve-Path -LiteralPath $HtmlPath).Path
$resolvedPdf = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($PdfPath)
$pdfDir = Split-Path -Parent $resolvedPdf

if (-not (Test-Path -LiteralPath $pdfDir)) {
  New-Item -ItemType Directory -Path $pdfDir | Out-Null
}

$browserCandidates = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
)

$browser = $browserCandidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1

if (-not $browser) {
  throw "Chrome or Edge was not found. Install one of them or render the HTML to PDF manually."
}

$htmlUri = (New-Object System.Uri($resolvedHtml)).AbsoluteUri
$args = @(
  "--headless=new",
  "--disable-gpu",
  "--no-pdf-header-footer",
  "--print-to-pdf=$resolvedPdf",
  $htmlUri
)

$process = Start-Process -FilePath $browser -ArgumentList $args -Wait -PassThru -WindowStyle Hidden

if ($process.ExitCode -ne 0) {
  throw "Browser PDF rendering failed with exit code $($process.ExitCode)."
}

if (-not (Test-Path -LiteralPath $resolvedPdf)) {
  throw "PDF was not created: $resolvedPdf"
}

Write-Host "PDF created: $resolvedPdf"
