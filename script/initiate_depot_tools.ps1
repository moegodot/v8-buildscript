
Push-Location "$env:MOEGODOT_BUILD_DIR/depot_tools"

if ($IsWindows) {
    cmd.exe /c "gclient"
}
else {
    gclient
}

Pop-Location
