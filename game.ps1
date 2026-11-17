Write-Host ""
Write-Host "===============================" -ForegroundColor Red
Write-Host "        HILLTOP ASSAULT        " -fOREGROUNDCOLOR YELLOW
Write-Host "===============================" -foregroundcolor Red
Start-Sleep -Seconds 2
Clear-Host
Write-Host ""
Write-Host ""
Write-Host "============================" -ForegroundColor Red
Write-Host " -- Survive The Wasteland --" -ForegroundColor Yellow
Write-Host " ----- Find Whats Left -----" -ForegroundColor Yellow
Write-Host "============================" -ForegroundColor Red
Start-Sleep -Seconds 2
Clear-Host
$menu = $true
while($menu)
{
Write-Host "=============================" -foregroundcolor  red
Write-host "         MAIN MENU           " -foregroundcolor  yellow
Write-Host "=============================" -foregroundcolor  red
Write-Host "1.    [[ New  Game ]]"
Write-Host "2.    [[ Load Game ]]"
Write-Host "3.    [[ Exit Game ]]"
Write-Host ""
$choice = read-host "Enter "
switch($choice)
{     
    "1"
    {
      Write-Host "Starting New Game ...."
    }
    "2"
    {
      Write-Host "Loading Game ...."
    }
    "3"
    {
      $exitmenu = $true
      while($exitmenu)
      {
        clear-host
       Write-Host "===========" -ForegroundColor Red
       Write-Host " Exit Game "  -ForegroundColor Red
       Write-Host "===========" -ForegroundColor Red
       Write-Host ""
       $ansforexit = Read-Host "Are You Sure [Y/N]"
       if($ansforexit -eq "N")
       {
        Clear-Host
        Write-Host ""
        Write-Host "Returning To Menu ...."
        Clear-host
        break
       }
       elseif($ansforexit -eq "Y")
       {
        Clear-Host
        Write-Host "====================" -ForegroundColor Green
        Write-Host "Thankyou For Playing" -ForegroundColor Green
        Write-Host "====================" -ForegroundColor Green
        Start-Sleep -Seconds 1
        $menu = $false
        break
       }
       else 
       {
         clear-host
         Write-Host ""
         Write-Host " Please Enter Valid Choice " -ForegroundColor Red
         start-sleep -seconds 1
         clear-host
       }
      }
      
    }
    default
    {
      Clear-Host
      Write-Host ""
      Write-Host " Please Enter A Valid Choice" -ForegroundColor Red
      Start-Sleep -Seconds 1
      Clear-Host
    }
}

}