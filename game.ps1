
# ==========================================
#          THE LOST KINGDOM
#          Main Game Launcher
# ==========================================

$ErrorActionPreference = "Stop"

$ProjectRoot = $PSScriptRoot
$SourceFolder = Join-Path $ProjectRoot "src"

# Load game modules
$Modules = @(
    "Player.ps1",
    "Story.ps1",
    "Events.ps1",
    "Exploration.ps1",
    "Menu.ps1"
)

foreach ($Module in $Modules) {
    $ModulePath = Join-Path $SourceFolder $Module

    if (-not (Test-Path $ModulePath)) {
        Write-Host "Missing module: $Module" -ForegroundColor Red
        exit 1
    }

    . $ModulePath
}

# Initialize game
Initialize-Player

# Start game
Start-Game
