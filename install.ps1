$installPath = "$env:USERPROFILE\HilltopAssault"

if(!(Test-Path $installPath))
{
  New-Item -ItemType Directory -Path $installPath | Out-Null
}

Invoke-WebRequest "https://raw.githubusercontent.com/Sutshi1201/HillTop-Assault/main/game.ps1" -OutFile "$installPath\game.ps1"

Write-Host "HILLTOP ASSAULT INSTALLED SUCCESSFULLY!" -ForegroundColor Green

Write-Host "Run the game using:"
Write-Host "cd $installPath"
Write-Host ".\game.ps1"