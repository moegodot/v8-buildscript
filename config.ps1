
# Branch of V8 to build
$env:MOEGODOT_V8_BRANCH = "14.4.137"

if ($IsWindows) {
    $env:MOEGODOT_OPTIONS_FILE = "args.windows"
}
else {
    $env:MOEGODOT_OPTIONS_FILE = "args.unix"
}

# Set git configuration to disable warnings
git config --global depot-tools.allowGlobalGitConfig false
