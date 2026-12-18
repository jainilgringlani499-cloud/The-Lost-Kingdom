
function Trigger-RandomEvent {

    $event = Get-Random -Minimum 1 -Maximum 7

    Write-Host ""

    switch ($event) {

        1 {
            Write-Host "You discovered an abandoned treasure chest!" -ForegroundColor Yellow
            $script:Player.Coins += 20
        }

        2 {
            Write-Host "You found an old traveller's pouch!" -ForegroundColor Green
            $script:Player.Coins += 10
        }

        3 {
            Write-Host "You found a healing herb!" -ForegroundColor Green
            $script:Player.Health = [Math]::Min(100, $script:Player.Health + 15)
        }

        4 {
            Write-Host "You encountered a mysterious traveller." -ForegroundColor Cyan
            Write-Host "He gives you 5 coins."
            $script:Player.Coins += 5
        }

        5 {
            Write-Host "A sudden storm slows your journey." -ForegroundColor DarkGray
            Write-Host "You lose 5 health."
            $script:Player.Health -= 5
        }

        6 {
            Write-Host "You discovered an ancient golden relic!" -ForegroundColor Yellow
            $script:Player.Coins += 30
            $script:Player.Inventory += "Golden Relic"
        }
    }

    Write-Host ""
    Write-Host "Health: $($script:Player.Health)" -ForegroundColor Red
    Write-Host "Coins: $($script:Player.Coins)" -ForegroundColor Yellow
}
