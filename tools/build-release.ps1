# Builds one ESOUI-ready zip per add-on into dist/.
# Each zip contains only the add-on folder; the version comes from the "## Version:" manifest line.

param(
    [string[]]$AddOns = @("LibGuildWeekStats", "GuildWeeklyReport")
)

$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $root "dist"
New-Item -ItemType Directory -Force -Path $dist | Out-Null

foreach ($addOn in $AddOns) {
    $folder = Join-Path $root $addOn
    $manifest = Join-Path $folder "$addOn.txt"
    if (-not (Test-Path $manifest)) { throw "Manifest not found: $manifest" }

    $versionLine = Select-String -Path $manifest -Pattern '^## Version:\s*(.+)$' | Select-Object -First 1
    if (-not $versionLine) { throw "No '## Version:' line in $manifest" }
    $version = $versionLine.Matches[0].Groups[1].Value.Trim()

    $zipPath = Join-Path $dist "$addOn-$version.zip"
    if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

    $zip = [System.IO.Compression.ZipFile]::Open($zipPath, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        # -Force also lists hidden/system files so they can be filtered out explicitly
        Get-ChildItem -Path $folder -Recurse -File -Force | ForEach-Object {
            # ESOUI expects forward slashes and the add-on folder as the top level entry
            $relative = $_.FullName.Substring($folder.Length + 1).Replace("\", "/")
            $segments = $relative.Split("/")
            # ESOUI upload rules: no hidden files/folders (.git, .vs, .idea, ...) and no OS junk
            $isHidden = ($segments | Where-Object { $_ -like ".*" -or $_ -eq "__MACOSX" }).Count -gt 0
            $isJunk = $_.Name -in @("desktop.ini", "Thumbs.db") -or $_.Extension -in @(".zip", ".rar", ".7z")
            $isHiddenAttribute = ($_.Attributes -band [System.IO.FileAttributes]::Hidden) -ne 0
            if ($isHidden -or $isJunk -or $isHiddenAttribute) {
                Write-Host "  skipped $relative"
                return
            }
            $entryName = "$addOn/$relative"
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $entryName) | Out-Null
        }
    }
    finally {
        $zip.Dispose()
    }
    Write-Host "Created $zipPath"
}
