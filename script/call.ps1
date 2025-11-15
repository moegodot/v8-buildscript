
Push-Location $PSScriptRoot
./../config.ps1
./initiate.ps1
./depot_tools.ps1

if ($env:MOEGODOT_INITIATE -eq "true") {
    ./fetch_v8.ps1
}

./compile.ps1
Pop-Location
