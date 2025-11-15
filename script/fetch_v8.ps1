
if (-not (Test-Path -Path $env:MOEGODOT_BUILD_DIR/v8)) {
    mkdir $env:MOEGODOT_BUILD_DIR/v8
    Push-Location $env:MOEGODOT_BUILD_DIR/v8
    fetch v8
    Pop-Location
}

Push-Location $env:MOEGODOT_BUILD_DIR/v8/v8

gclient sync

git checkout $env:MOEGODOT_V8_BRANCH

gclient runhooks

Pop-Location
