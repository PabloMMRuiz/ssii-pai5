param(
    [Parameter(Position = 0)]
    [ValidateSet("build", "up", "shell", "status", "logs", "down")]
    [string]$Action = "up"
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $PSScriptRoot

Push-Location $ProjectRoot
try {
    switch ($Action) {
        "build"  { docker compose build attacker }
        "up"     { docker compose up --detach attacker }
        "shell"  { docker compose exec attacker bash }
        "status" { docker compose ps }
        "logs"   { docker compose logs attacker }
        "down"   { docker compose down }
    }
}
finally {
    Pop-Location
}

