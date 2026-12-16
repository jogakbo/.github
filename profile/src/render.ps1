# how.png 다시 그리기: Edge headless 로 how.html 을 2배 해상도로 찍는다
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$out = Join-Path (Split-Path -Parent $here) "how.png"
$src = "file:///" + ((Join-Path $here "how.html") -replace "\\","/")
& $edge --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 --window-size=1280,680 --virtual-time-budget=8000 "--screenshot=$out" $src | Out-Null
Write-Output "saved $out"
