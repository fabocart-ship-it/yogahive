$ErrorActionPreference = 'Stop'

$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$Port = 5500
$Python = 'C:\Users\Admin\AppData\Local\Programs\Python\Python311\python.exe'

Set-Location $ProjectRoot
Write-Host "Serving Yogaline from $ProjectRoot"
Write-Host "Open http://localhost:$Port/ or http://127.0.0.1:$Port/"
& $Python -m http.server $Port --bind 0.0.0.0
