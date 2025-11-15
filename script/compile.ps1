
$v8_build_root = "$env:MOEGODOT_BUILD_DIR/v8/v8/out"

if (-not (Test-Path -Path $v8_build_root)) {
    New-Item -Path $v8_build_root -ItemType Directory
}

$v8_build_root = (Resolve-Path $v8_build_root).Path

if (-not (Test-Path -Path "$v8_build_root/args_list_project")) {
    New-Item -Path "$v8_build_root/args_list_project" -ItemType Directory
}

$v8_build = "$v8_build_root/$env:MOEGODOT_OPTIONS_FILE"

if (-not (Test-Path -Path $v8_build)) {
    New-Item -Path $v8_build -ItemType Directory
}

$v8_build = (Resolve-Path $v8_build).Path

Write-Host "Use arguments: $env:MOEGODOT_OPTIONS_FILE"
Write-Host "===Build V8 with options==="
Write-Host $(Get-Content "$env:MOEGODOT_ROOT_DIR/$env:MOEGODOT_OPTIONS_FILE" -Raw)
Write-Host "===Options end==="
Write-Host Copy "$env:MOEGODOT_ROOT_DIR/$env:MOEGODOT_OPTIONS_FILE" to "$v8_build/args.gn"
Copy-Item "$env:MOEGODOT_ROOT_DIR/$env:MOEGODOT_OPTIONS_FILE" -Destination "$v8_build/args.gn"

#=== FIX
Copy-Item "$env:MOEGODOT_ROOT_DIR/compute_build_timestamp.py" -Destination "$env:MOEGODOT_BUILD_DIR/v8/v8/build/compute_build_timestamp.py"

Push-Location $env:MOEGODOT_BUILD_DIR/v8/v8
if ($env:MOEGODOT_INITIATE -eq "true") {
    gn gen "./out/args_list_project/" "--args="
    gn args --list "./out/args_list_project/" > "$env:MOEGODOT_ROOT_DIR/available_args.txt"
}
Write-Host "===Build V8==="
Write-Host "Execute" gn gen "./out/$env:MOEGODOT_OPTIONS_FILE/"
gn gen "./out/$env:MOEGODOT_OPTIONS_FILE/"
Write-Host "Execute" ninja -C "./out/$env:MOEGODOT_OPTIONS_FILE/" v8_monolith
ninja -C "./out/$env:MOEGODOT_OPTIONS_FILE/" v8
Pop-Location
