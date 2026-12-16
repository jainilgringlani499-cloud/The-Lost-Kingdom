function Start-Game {

    while ($true) {
        Clear-Host

        Write-Host "====== THE LOST KINGDOM ======" -ForegroundColor Yellow
        Write-Host "1. Start Adventure"
        Write-Host "2. Player Status"
        Write-Host "3. Exit"

        $choice = Read-Host "Choose"

        switch ($choice) {
            "1" {
                Show-Introduction
                Start-Exploration
                Read-Host "Press Enter to continue"
            }

            "2" {
                Show-PlayerStatus
                Read-Host "Press Enter to return"
            }

            "3" {
                Write-Host "Thanks for playing!"
                return
            }

            default {
                Write-Host "Invalid choice!" -ForegroundColor Red
                Start-Sleep -Seconds 1
            }
        }
    }
}