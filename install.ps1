<#
.SYNOPSIS
    File Shredder installer / launcher.

.DESCRIPTION
    Downloads file-shredder.ps1 from the GitHub repository to
    %LOCALAPPDATA%\file-shredder and runs it.

.EXAMPLE
    irm https://raw.githubusercontent.com/TheJSurfer/file-shredder/main/install.ps1 | iex
#>

$ErrorActionPreference = 'Stop'

# GitHub requires TLS 1.2 or newer; older Windows PowerShell defaults to TLS 1.0.
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$installDir = Join-Path $env:LOCALAPPDATA 'file-shredder'
$scriptPath = Join-Path $installDir 'file-shredder.ps1'
$url = 'https://raw.githubusercontent.com/TheJSurfer/file-shredder/main/file-shredder.ps1'

New-Item -ItemType Directory -Force -Path $installDir | Out-Null

Write-Host 'Downloading File Shredder...' -ForegroundColor Cyan
Invoke-WebRequest -Uri $url -OutFile $scriptPath -UseBasicParsing

Write-Host "Installed to: $scriptPath" -ForegroundColor Green
Write-Host 'Starting File Shredder...' -ForegroundColor Cyan
Write-Host ''

& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $scriptPath
