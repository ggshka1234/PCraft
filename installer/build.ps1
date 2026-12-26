param(
    [string]$Compiler = 'ISCC.exe'
)
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    $csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
    & $csc /nologo /target:winexe /optimize+ /win32icon:PCraft.ico /out:PCraft.exe Start.cs
    if ($LASTEXITCODE -ne 0) { throw 'Launcher compilation failed' }
    & $Compiler pcraft.iss
    if ($LASTEXITCODE -ne 0) { throw 'Installer compilation failed' }
} finally {
    Pop-Location
}