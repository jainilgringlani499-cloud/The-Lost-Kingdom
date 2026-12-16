
# PLAYER SYSTEM

$script:Player = @{
    Name = ""
    Health = 100
    Coins = 0
    Inventory = @()
    Location = "Mysterious Forest"
}

function Initialize-Player {

    $script:Player.Name = Read-Host "Enter your adventurer name"

    if ([string]::IsNullOrWhiteSpace($script:Player.Name)) {
        $script:Player.Name = "Adventurer"
    }

    Write-Host ""
    Write-Host "Welcome, $($script:Player.Name)!" -ForegroundColor Yellow
    Write-Host "Your adventure is about to begin..."
    Start-Sleep -Seconds 2
}

function Show-PlayerStatus {

    Write-Host ""
    Write-Host "========== PLAYER STATUS ==========" -ForegroundColor Cyan
    Write-Host "Name: $($script:Player.Name)"
    Write-Host "Health: $($script:Player.Health)/100"
    Write-Host "Coins: $($script:Player.Coins)"
    Write-Host "Location: $($script:Player.Location)"
    Write-Host "Inventory: $($script:Player.Inventory -join ', ')"
    Write-Host "==================================="
}
