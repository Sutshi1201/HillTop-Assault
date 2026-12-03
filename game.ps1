function Start-OpeningStory
{
Write-Host ""
Write-host "Just Few Hours Before The Attack "
Start-sleep -Milliseconds 50
Write-Host "Joe And His Family "
Start-sleep -Seconds 2
clear-host
Write-Host "         0          "
Write-Host "    0 _ /|\       "
Write-Host "    ||   | \o      "
Write-host "   |TT  /|  |\      "
Write-Host "   |** / |  |\       " 
Start-Sleep -Seconds 2
Clear-host
Write-Host "             \|/            " -ForegroundColor Yellow
Write-Host "           -- O --              " -ForegroundColor DarkYellow
Write-host "             /|\             " -ForegroundColor Yellow
Write-Host "          __________             " 
Write-Host "         /\_\_\_\_\_\            " 
Write-Host "        /  \_\_\_\_\_\         "  
Write-Host "       /____\_\_\_\_\_\          "
Write-Host "       |    |         |         "  
Write-Host "       |    | []   [] |         "         
Write-Host "       |____|_________|       "
Write-Host ""
Start-sleep -Seconds 2
Write-host "Then They Arrived"
Start-Sleep -Seconds 1
Write-Host "THE UNVITED"
Start-sleep -seconds 1
Clear-host
Write-Host "                  ___    " -ForegroundColor Gray
Write-Host "                 /   \   " -ForegroundColor Gray
Write-host "                 \___/ " -ForegroundColor Gray
Write-Host "               __________                    " 
Write-Host "              /\_\_\_\_\_\           -,-[]    " 
Write-Host "             /  \_\_\_\_\_\      0        " 
Write-Host "     0      /____\_\_\_\_\_\  -,-||      "
Write-Host "     []-,-  |    |         |     ||      " 
Write-Host "     []     |    | []   [] |     /\      "
Write-Host "     /\     |____|_________|    /  \     "
Write-Host ""
Start-Sleep -Seconds 2
Clear-Host
Write-Host "RUN BILL!!"
Write-Host "PROTUCT OUR CHILD"
Start-sleep -Seconds 1        
Write-Host "                          /[]         "
Write-Host "     0             {RUN} /'    0     "
Write-Host "    /|---            0      -,-||    "
Write-Host "  o/ |               ||        ||     "
Write-Host "  | /|              |TT        |\     "
Write-Host " /|/ |              |**        | \     "
Start-sleep -Seconds 2
Clear-Host
Write-Host "                            "
Write-Host "            0               "
Write-Host "            |\           "
Write-Host "            | \o                "
Write-Host "            |\ |                  "
Write-Host "            \ \ \              "
start-sleep -Seconds 2
Write-Host " GUNSHOTS "
Start-Sleep -Seconds 2
Clear-Host
Write-Host ""
Write-Host "===============================" -ForegroundColor Red
Write-Host "        HILLTOP ASSAULT        " -fOREGROUNDCOLOR YELLOW
Write-host "          GREENHILLS            " -ForegroundColor GREEN
Write-Host "===============================" -foregroundcolor Red
Start-sleep -Seconds 2
Clear-Host
Start-GreenHills
} 
function Start-GreenHills
{
  Start-Driving
}
function Start-Driving
{
  $highscorefile = Join-Path $PSScriptRoot "highscore.txt"
if(Test-Path $highscorefile)
{
  $highscore = [int](Get-Content $highscorefile)
}
else
{
  $highscore = 0
}
  $lane = 2
  $driving = $true
  $carhealth = 100
  $earned = 0
  $distance = 0
  $enimies = @()
  $tick = 0

  while($driving -and $carhealth -gt 0 )
  {
    $tick++
    $distance++
    $difficulty = [Math]::Floor($distance/100)
    if($distance -ge 500 -and !$bossActice -and !$bossDefeated)
    {
      $bossActice = $true
      $bossHealth = $bossMaxHealth

      Clear-Host
      Write-Host "==========================" -ForegroundColor Red
      Write-Host "   WARNING: BOSS ALERT     " -ForegroundColor Red
      Write-Host "==========================" -ForegroundColor Red
      Write-Host ""
      Write-Host "  THE WARLORD HAS ARRIVED! " -ForegroundColor Yellow
       Start-Sleep -Seconds 3
    }
    while([Console]::KeyAvailable)
    {
      $key = [Console]::ReadKey($True).Key.ToString()
      Switch($key)
      {
        "A"
        {
          if($lane -gt 1)
          {
            $lane--
          }
        }
        "D"
        {
          if($lane -lt 3)
          {
            $lane++
          }
          
         
        }
         "Spacebar"
        {
            $target = $enimies | Where-Object { $_.Lane -eq $lane} | Sort-Object Row -Descending | Select-Object -First 1
            if($target)
            {
              $target.Health--
              if($target.Health -le 0)
              {
                $enimies = @($enimies | Where-Object { $_.ID -ne $target.ID })
                $earned += 25
                Write-Host "ENEMY ELIMINATED!"
              }
              else 
              {
                Write-Host "ENEMY HIT! Remaining Health : $($target.health)" 
              }
            }
                                                                                                                  
        }
         "q"
          {
            $driving = $false
          }
      }
    }  
      if($tick %12 -eq 0 )
      {
        $enimies += [PSCustomObject]@{
          ID = $tick
          Lane = Get-Random -minimum 1 -Maximum 4
          Row = 0
          Health = 1 + $difficulty
        }
      }
      $remaining = @()
      foreach($enemy in $enimies)
      {
        $moveEvery = [math]::Max(1,4 - $difficulty)
        if($tick % $moveEvery -eq 0)
        {
          $enemy.Row++
        }
        if($distance -ge 300)
        {
          $laneChnageRate = 6
          if($distance -ge 400)
          {
            $laneChnageRate = 3
          }
          if($tick % $laneChnageRate -eq 0)
          {
            do
            {
              $newlane = Get-Random -Minimum 1 -Maximum 4
            }
            while ($newlane -eq $enemy.Lane) 
            {
              $enemy.Lane = $newlane
            }

          }
        }
        if($enemy.Row -ge 7)
        {
          if($enemy.Lane -eq $lane)
          {
            $carhealth -= 25
            Write-Host "YOU HIT AN ENEMY!"
          }
          else 
          {
               $earned += 5    
          }
        }
        else 
        {
           $remaining += $enemy
        }
      }
      $enimies = $remaining
      if($bossActice)
      {
        if($tick % 12 -eq 0)
        {
          do
          {
            $newBossLane = Get-Random -minimum 1 -Maximum 4
          }
          while ($newBossLane -eq $BossLane)
          {
            $bossLane = $newBossLane
          }
        }
        if($tick % 20 -eq 0)
        {
          if($bossLane -eq $lane)
          {
            $carhealth -= 10
            Write-Host "The Warlord Hit yr car"
          }
        }
      }
    
     
      Clear-Host
      Write-Host "=================="
      Write-Host "   GREEN HILLS"
      Write-Host "=================="
      Write-Host "Money Earned : $earned "
      Write-Host "Distance = $distance km"
      Write-host "CarHealth = $carhealth "
      Write-Host ""
      Write-Host ""
      Write-Host "         HIGHWAY"
      Write-Host ""
      for($row = 0; $row -le 7;$row++)
      {
        $line = ""
        for($column = 1;$column -le 3;$column ++)
        {
          $cell = "|"
          $enemyhere = $enimies | Where-Object{ $_.Lane -eq $column -and $_.Row -eq $row} | Select-Object -First 1
          if($enemyhere )
          {
            $cell = "[E]"
          }
          elseif($row -eq 7 -and $column -eq $lane)
          {
            $cell = "[Car]"
          }
          $line += ("{0,-12}" -f $cell)


        }
        Write-host $line
      }
      Write-host ""
      Write-host "A: LEFT | D: RIGHT | SPACEBAR: SHOOT | Q: QUIT "
      start-sleep -milliseconds 250
    


  }
  if($earned -gt $highscore)
{
  $highscore = $earned
  Set-Content -Path $highscorefile -Value $highscore
}
  $script:money += $earned 
  Clear-Host
  Write-Host "Drive Completed"
  Write-Host "Distance: $distance KM"
  Write-Host "Money Earned: $earned"
  Write-Host "Total Money: $money"
  if($carhealth -lt 0)
  {
    Write-host " YOUR CAR WAS DESTROYED! "
  }

  READ-HOST "PRESS ENTER TO COMTINUE"
}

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
Write-Host "2.    [[ High Score ]]"
Write-Host "3.    [[ Exit Game ]]"
Write-Host ""
$choice = read-host "Enter "
switch($choice)
{     
    "1"
    {
      Write-host ""
      Write-Host "Starting New Game ...."
      clear-host
      write-host ""
      write-host "================="
      write-host "   CHAPTER ONE   "
      write-host "================="
      Start-Sleep -Seconds 2
      Clear-Host
      Write-host "=====================" -ForegroundColor Red
      Write-host "    The Beginning    " -foregroundcolor yellow
      Write-host "=====================" -ForegroundColor Red
      Write-host "LOCATION : GREENHILLS " -FOREGROUNDCOLOR GREEN
      Start-sleep -seconds 2
      Clear-host 
      $prologescreen = $true
      while($prologescreen)
      {
      Write-host "====================="
      Write-Host "      Prologe "
      Write-host "====================="
      Write-host "1.    [[WATCH]]"
      wRite-host "2.    [[SKIP ]]"
      $prologe = Read-Host "Enter"
      if($prologe -eq "1")
      {
        Clear-Host
        Start-OpeningStory
        $prologescreen = $false
      }
     elseif($prologe -eq "2")
      {
        Clear-Host
        $prologescreen = $false
        Write-Host "Loading GreenHills ....."
        Start-sleep -Seconds 1
        Clear-Host
        Start-GreenHills
      }
      else 
      {
        Clear-Host
        Write-host "Enter A Valid Choice" -ForegroundColor Red
        Start-Sleep -seconds 1
        Clear-Host
      }
      }
    }
    "2"
{
  Clear-Host
  $highscorefile = Join-Path $PSScriptRoot "highscore.txt"
  if(Test-Path $highscorefile)
  {
    $highscore = Get-Content $highscorefile
  }
  else
  {
    $highscore = 0
  }
  Write-Host "===============================" -ForegroundColor Red
  Write-Host "          HIGH SCORE           " -ForegroundColor Yellow
  Write-Host "===============================" -ForegroundColor Red
  Write-Host ""
  Write-Host "       BEST DISTANCE SCORE"
  Write-Host ""
  Write-Host "          $highscore" -ForegroundColor Green
  Write-Host ""
  Read-Host "PRESS ENTER TO RETURN"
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
        Write-Host "====================" -ForegroundColor DarkGreen
        Write-Host "Thankyou For Playing" -ForegroundColor DarkGreen
        Write-Host "====================" -ForegroundColor DarkGreen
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