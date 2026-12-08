# ビルド: build\A1KEYCHK.BIN と build\a1keychk.dsk (720KB, AUTOEXEC.BAS で自動起動)
#  -Test を付けると Z80 エミュレータでの確認 (tests\Emu.cs) も行う
param([switch]$Test)
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force build | Out-Null

& .\tools\sjasmplus\sjasmplus.exe --nologo --msg=war --lst=build/a1keychk.lst --sym=build/a1keychk.sym src/a1keychk.asm
if ($LASTEXITCODE -ne 0) { throw 'assemble failed' }

& .\tools\make-dsk.ps1 -Out build\a1keychk.dsk -Files disk\AUTOEXEC.BAS, disk\A1KEYCHK.BAS, build\A1KEYCHK.BIN
Get-Item build\A1KEYCHK.BIN, build\a1keychk.dsk | Select-Object Name, Length | Format-Table -AutoSize

if ($Test) {
    $csc = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
    & $csc /nologo /codepage:65001 /optimize+ /out:build\Emu.exe /r:System.Drawing.dll tests\Z80.cs tests\Emu.cs
    if ($LASTEXITCODE -ne 0) { throw 'Emu.exe build failed' }
    & .\build\Emu.exe build\A1KEYCHK.BIN build
    if ($LASTEXITCODE -ne 0) { Write-Host 'emulator test FAILED' -ForegroundColor Red; exit 1 }
    Write-Host 'emulator test passed (画面: build\preview-*.png)' -ForegroundColor Green
}
