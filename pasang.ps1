$ErrorActionPreference = 'Stop'
try {
  $tujuan = Join-Path $env:LOCALAPPDATA 'Dompetku'
  New-Item -ItemType Directory -Force $tujuan | Out-Null
  Copy-Item (Join-Path $PSScriptRoot '*') $tujuan -Recurse -Force
  $edge = @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe", "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
  if (-not $edge) { throw 'Microsoft Edge tidak ditemukan.' }
  $url = ([Uri](Join-Path $tujuan 'index.html')).AbsoluteUri
  $link = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Dompetku.lnk'
  $s = (New-Object -ComObject WScript.Shell).CreateShortcut($link)
  $s.TargetPath = $edge
  $s.Arguments = "--app=`"$url`""
  $s.IconLocation = Join-Path $tujuan 'dompetku.ico'
  $s.Save()
  Write-Host 'Selesai. Buka Dompetku lewat ikon di Desktop.'
} catch {
  Write-Host "Gagal: $_"
}
