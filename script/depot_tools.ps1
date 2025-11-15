
if (-not (Test-Path -Path $env:MOEGODOT_BUILD_DIR/depot_tools)) {
    git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git "$env:MOEGODOT_BUILD_DIR/depot_tools"

    ./initiate_depot_tools.ps1
}

if ($IsWindows) {
    $env:PATH = "$env:MOEGODOT_BUILD_DIR/depot_tools;$env:PATH"
}
else {
    $env:PATH = "$env:MOEGODOT_BUILD_DIR/depot_tools:$env:PATH"
}
