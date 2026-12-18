
function Start-Exploration {

    while ($true) {

        Clear-Host

        Write-Host "==================================" -ForegroundColor DarkGreen
        Write-Host "       THE MYSTERIOUS FOREST" -ForegroundColor Green
        Write-Host "==================================" -ForegroundColor DarkGreen

        Write-Host ""
        Write-Host "Three paths lie ahead of you..."
        Write-Host ""
        Write-Host "1. The Dark Forest"
        Write-Host "2. The River Path"
        Write-Host "3. The Ancient Trail"
        Write-Host "4. Check Player Status"
        Write-Host "5. Return to Main Menu"
        Write-Host ""

        $choice = Read-Host "Choose your path"

        switch ($choice) {

            "1" {
                $script:Player.Location = "Dark Forest"
                Write-Host "`nYou enter the dark forest..." -ForegroundColor DarkGreen
                Start-Sleep -Seconds 2
                Trigger-RandomEvent
                Read-Host "`nPress Enter to continue"
            }

            "2" {
                $script:Player.Location = "River Path"
                Write-Host "`nYou follow the sound of flowing water..." -ForegroundColor Cyan
                Start-Sleep -Seconds 2
                Trigger-RandomEvent
                Read-Host "`nPress Enter to continue"
            }

            "3" {
                $script:Player.Location = "Ancient Trail"
                Write-Host "`nYou discover an ancient stone pathway..." -ForegroundColor Yellow
                Start-Sleep -Seconds 2
                Trigger-RandomEvent
                Read-Host "`nPress Enter to continue"
            }

            "4" {
                Show-PlayerStatus
                Read-Host "`nPress Enter to continue"
            }

            "5" {
                return
            }

            default {
                Write-Host "Invalid choice!" -ForegroundColor Red
                Start-Sleep -Seconds 1
            }
        }

        if ($script:Player.Health -le 0) {
            Write-Host "`nYour adventure has ended!" -ForegroundColor Red
            $script:Player.Health = 0
            Read-Host "Press Enter to return"
            return
        }
    }
}
