<#
  make-deploy-zip.ps1  -  builds hg-deploy.zip for hg.com.pk

  Puts ONLY the files the live site needs into hg-deploy.zip, at the top
  level of the zip, so it extracts straight into the site folder
  (/public_html/hgcom or /public_html/staging.hg.com.pk).

  Run from anywhere:   powershell -ExecutionPolicy Bypass -File .\make-deploy-zip.ps1
  Windows PowerShell 5.1 or later. Nothing is changed except hg-deploy.zip.
#>
[CmdletBinding()]
param(
  [string]$OutFile = 'hg-deploy.zip'
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$Root       = Split-Path -Parent $MyInvocation.MyCommand.Path
$ScriptName = Split-Path -Leaf $MyInvocation.MyCommand.Path
$OutPath    = if ([IO.Path]::IsPathRooted($OutFile)) { $OutFile } else { Join-Path $Root $OutFile }

# ---- What stays out -------------------------------------------------------
# Folders skipped entirely (matched by folder name, at any depth).
$ExcludeDirs = @('.git', '.vscode', '.claude', '.idea', 'node_modules',
                 'screenshots', 'tools', 'uploads', '__MACOSX')
# Files skipped by exact name (any folder).
$ExcludeNames = @('.gitignore', '.gitattributes', '.thumbnail', '.DS_Store',
                  'Thumbs.db', 'desktop.ini', 'README.md', 'htaccess-staging.txt',
                  $ScriptName, (Split-Path -Leaf $OutPath),
                  # design-tool leftovers inside _ds that no page loads
                  '_ds_bundle.js', '_ds_manifest.json', '_adherence.oxlintrc.json')
# Files skipped by wildcard (any folder).
$ExcludePatterns = @('.env*', '*.md', '*.zip', '*.ps1', '*.docx', '*.log',
                     '*.bak', '*.tmp', '*~')
# Hidden (dot) files that ARE needed. Everything else starting with "." is left out.
$AllowDotFiles = @('.htaccess')

$included = New-Object System.Collections.Generic.List[object]
$excluded = New-Object System.Collections.Generic.List[string]

function Get-Rel([string]$full) {
  return $full.Substring($Root.Length).TrimStart('\', '/').Replace('\', '/')
}

function Walk([string]$dir) {
  foreach ($item in Get-ChildItem -LiteralPath $dir -Force) {
    $rel = Get-Rel $item.FullName
    if ($item.PSIsContainer) {
      if ($ExcludeDirs -contains $item.Name -or $item.Name.StartsWith('.')) {
        $n = @(Get-ChildItem -LiteralPath $item.FullName -Recurse -Force -File -ErrorAction SilentlyContinue).Count
        $excluded.Add("$rel/  (folder, $n files)")
        continue
      }
      Walk $item.FullName
      continue
    }
    $name = $item.Name
    $skip = $false
    if ($ExcludeNames -contains $name) { $skip = $true }
    foreach ($p in $ExcludePatterns) { if ($name -like $p) { $skip = $true } }
    if ($name.StartsWith('.') -and -not ($AllowDotFiles -contains $name)) { $skip = $true }
    if ($skip) { $excluded.Add($rel) } else { $included.Add($item) }
  }
}

Walk $Root

# ---- Safety checks ---------------------------------------------------------
$relIncluded = $included | ForEach-Object { Get-Rel $_.FullName }

$required = @('index.html', '404.html', '.htaccess', 'support.js',
              'SiteHeader.dc.html', 'SiteFooter.dc.html',
              'privacy-policy/index.html', 'terms/index.html',
              'assets/vendor/react.production.min.js',
              'assets/vendor/react-dom.production.min.js')
$missing = $required | Where-Object { $relIncluded -notcontains $_ }
if ($missing) { throw "Required file(s) missing, zip NOT built: $($missing -join ', ')" }

$hidden = $relIncluded | Where-Object {
  ($_ -split '/') | Where-Object { $_.StartsWith('.') -and $AllowDotFiles -notcontains $_ }
}
if ($hidden) { throw "Hidden file(s) slipped through, zip NOT built: $($hidden -join ', ')" }

# ---- Build the zip (forward-slash entry names, so Linux/cPanel extracts it cleanly)
if (Test-Path -LiteralPath $OutPath) { Remove-Item -LiteralPath $OutPath -Force }
$zip = [System.IO.Compression.ZipFile]::Open($OutPath, [System.IO.Compression.ZipArchiveMode]::Create)
try {
  foreach ($f in $included) {
    [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
      $zip, $f.FullName, (Get-Rel $f.FullName), [System.IO.Compression.CompressionLevel]::Optimal)
  }
} finally { $zip.Dispose() }

# ---- Report ----------------------------------------------------------------
Write-Host ''
Write-Host "Left OUT of the zip ($($excluded.Count)):" -ForegroundColor Yellow
$excluded | Sort-Object | ForEach-Object { Write-Host "  - $_" }

Write-Host ''
Write-Host 'Top level of the zip:' -ForegroundColor Cyan
$relIncluded | ForEach-Object { ($_ -split '/')[0] + $(if ($_ -like '*/*') { '/' } else { '' }) } |
  Sort-Object -Unique | ForEach-Object { Write-Host "  $_" }

$size = [math]::Round((Get-Item -LiteralPath $OutPath).Length / 1MB, 2)
Write-Host ''
Write-Host "Built $OutPath  -  $($included.Count) files, $size MB" -ForegroundColor Green

if (Select-String -LiteralPath (Join-Path $Root '.htaccess') -SimpleMatch 'HG-MERGE-PENDING' -Quiet) {
  Write-Host ''
  Write-Host 'WARNING: .htaccess still says HG-MERGE-PENDING.' -ForegroundColor Red
  Write-Host '  Paste the live server''s existing .htaccess rules into it (see the note at' -ForegroundColor Red
  Write-Host '  the top of the file), remove that line, and run this script again BEFORE' -ForegroundColor Red
  Write-Host '  uploading - otherwise the server''s current rules will be overwritten.' -ForegroundColor Red
}
