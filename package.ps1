$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root = Join-Path $PSScriptRoot 'MonsterRunner-Windows'
$out = New-Item -ItemType Directory -Force -Path (Join-Path $PSScriptRoot 'dist')
$name = 'MonsterRunner-Windows-x64.zip'
$path = Join-Path $out.FullName $name
foreach ($item in 'MonsterRunner.exe','UnityPlayer.dll','MonsterRunner_Data','MonoBleedingEdge','README.txt') {
    if (!(Test-Path -LiteralPath (Join-Path $root $item))) { throw "Missing $item" }
}
$zip = [IO.Compression.ZipFile]::Open($path, 'Create')
try {
    foreach ($file in Get-ChildItem -LiteralPath $root -File -Recurse -Exclude '*.mp4') {
        $entry = $file.FullName.Substring($PSScriptRoot.Length + 1).Replace('\','/')
        [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $file.FullName, $entry)
    }
} finally {
    $zip.Dispose()
}
$hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
"$hash  $name" | Set-Content -Encoding ascii -LiteralPath "$path.sha256"
Get-Item -LiteralPath $path
