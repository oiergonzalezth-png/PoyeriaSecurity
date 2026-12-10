# Instala PoyeriaSecurity (ultima version) desde GitHub Releases.
# Uso (en PowerShell):  irm https://raw.githubusercontent.com/oiergonzalezth-png/PoyeriaSecurity/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$repo = 'oiergonzalezth-png/PoyeriaSecurity'
$h = @{ 'User-Agent' = 'PoyeriaSecurity-Install' }

Write-Host 'Buscando la ultima version de PoyeriaSecurity...'
$rel = Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest" -Headers $h
$asset = $rel.assets | Where-Object { $_.name -eq 'PoyeriaSecurity-Setup.exe' } | Select-Object -First 1
if (-not $asset) { throw 'No se encontro el instalador en la ultima version.' }
$m = [regex]::Match([string]$rel.body, 'SHA256:\s*([0-9A-Fa-f]{64})')
if (-not $m.Success) { throw 'La version no publica su huella (SHA-256); instalacion cancelada.' }

$tmp = Join-Path $env:TEMP 'PoyeriaSecurity-Setup.exe'
Write-Host "Descargando PoyeriaSecurity $($rel.tag_name)..."
Invoke-WebRequest $asset.browser_download_url -OutFile $tmp -UseBasicParsing -Headers $h

# comprueba que el archivo descargado no esta danado ni alterado
if ((Get-FileHash $tmp -Algorithm SHA256).Hash -ne $m.Groups[1].Value.ToUpper()) {
    Remove-Item $tmp -Force
    throw 'El archivo descargado no coincide con la huella publicada. Instalacion cancelada.'
}
Write-Host 'Archivo verificado. Abriendo el instalador...'
Start-Process $tmp
