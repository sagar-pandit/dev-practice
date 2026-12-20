<#
.SYNOPSIS
    Checks that every tool from SETUP.md is installed and new enough.
.DESCRIPTION
    Prints one green PASS or red FAIL line per check, with a hint for each failure.
    Read-only: it installs nothing and changes no settings.
    Exit code: 0 when everything passes, 1 when at least one check fails.
.EXAMPLE
    cd C:\dev\repo\dev-practice
    .\scripts\verify-setup.ps1
#>

$script:passed = 0
$script:failed = 0

function Write-Result {
    param([string]$Name, [bool]$Ok, [string]$Detail, [string]$Hint)

    if ($Ok) {
        $script:passed++
        Write-Host ("PASS  {0,-24} {1}" -f $Name, $Detail) -ForegroundColor Green
    }
    else {
        $script:failed++
        Write-Host ("FAIL  {0,-24} {1}" -f $Name, $Detail) -ForegroundColor Red
        Write-Host ("      Hint: {0}" -f $Hint) -ForegroundColor Yellow
    }
}

# Runs a program and returns its normal output as one string ("" if it can't run).
function Get-ToolOutput {
    param([string]$Command, [string[]]$Arguments)

    if (-not (Get-Command $Command -ErrorAction SilentlyContinue)) { return "" }
    try {
        $text = (& $Command @Arguments 2>$null | Out-String)
        # Remove color codes so version numbers can be read reliably
        return ($text -replace "\x1b\[[0-9;]*m", "").Trim()
    }
    catch { return "" }
}

# Finds the first version number that follows $Pattern. Returns $null if there is none.
function Get-VersionFromText {
    param([string]$Text, [string]$Pattern = "")

    if ($Text -match ($Pattern + "(\d+\.\d+(?:\.\d+)?)")) { return [version]$Matches[1] }
    return $null
}

function Test-ToolVersion {
    param(
        [string]$Name, [string]$Command, [string[]]$Arguments,
        [version]$Minimum, [string]$Hint, [string]$Pattern = ""
    )

    $found = Get-VersionFromText (Get-ToolOutput $Command $Arguments) $Pattern
    if ($null -eq $found) {
        Write-Result $Name $false "not found" "$Hint If you installed it a moment ago, open a new window first."
    }
    elseif ($found -lt $Minimum) {
        Write-Result $Name $false "$found is older than $Minimum" $Hint
    }
    else {
        Write-Result $Name $true "$found"
    }
}

$oldAnalytics = $env:NG_CLI_ANALYTICS
$oldWslUtf8 = $env:WSL_UTF8
$env:NG_CLI_ANALYTICS = "false"   # stops the Angular CLI from asking a question here
$env:WSL_UTF8 = "1"               # makes wsl.exe print text this script can read

try {
    Write-Host ""
    Write-Host "Checking your setup. This can take a minute."
    Write-Host ""

    # 1. PowerShell 7
    $ps = $PSVersionTable.PSVersion
    Write-Result "PowerShell 7" ($ps.Major -ge 7) "$ps" "Open PowerShell 7, not Windows PowerShell 5.1. See SETUP.md, Step 1."

    # 2. VS Code
    Test-ToolVersion "VS Code" "code" @("--version") "1.100" "See SETUP.md, Step 2."

    # 3. .NET SDK 10 (other SDK versions may be installed next to it)
    $sdk = Get-VersionFromText (Get-ToolOutput "dotnet" @("--list-sdks")) "(?m)^(?=10\.)"
    $sdkText = if ($sdk) { "$sdk" } else { "no 10.0.x SDK found" }
    Write-Result ".NET SDK 10" ($null -ne $sdk) $sdkText "See SETUP.md, Step 3. Then open a new window."

    # 4. Node.js and npm (Angular 22 supports 22.22.3+, 24.15+ and 26.x, but not 23.x or 25.x)
    $node = Get-VersionFromText (Get-ToolOutput "node" @("-v"))
    $nodeOk = ($null -ne $node) -and ($node -ge [version]"24.15.0") -and ($node.Major % 2 -eq 0)
    $nodeText = if ($node) { "$node" } else { "not found" }
    Write-Result "Node.js" $nodeOk $nodeText "Install the LTS version, 24.15 or newer. See SETUP.md, Step 4."
    Test-ToolVersion "npm" "npm" @("-v") "11.0" "npm comes with Node.js. See SETUP.md, Step 4."

    # 5. Git
    Test-ToolVersion "Git" "git" @("--version") "2.40" "See SETUP.md, Step 5."

    # 6. Angular CLI
    Test-ToolVersion "Angular CLI" "ng" @("version") "22.0" "See SETUP.md, Step 6." "Angular CLI\D*"

    # 7. WSL2
    $wsl = Get-VersionFromText (Get-ToolOutput "wsl" @("--version"))
    $wslDefaultIsOne = (Get-ToolOutput "wsl" @("--status")) -match "(?m):\s*1\s*$"
    if ($null -eq $wsl) {
        Write-Result "WSL2" $false "not found, or very old" "See SETUP.md, Step 7. If WSL is installed, run: wsl --update"
    }
    elseif ($wsl -lt [version]"2.1.5") {
        Write-Result "WSL2" $false "$wsl is older than 2.1.5" "Run: wsl --update"
    }
    elseif ($wslDefaultIsOne) {
        Write-Result "WSL2" $false "default version is 1" "Run: wsl --set-default-version 2"
    }
    else {
        Write-Result "WSL2" $true "$wsl"
    }

    # 8. Docker Desktop and Compose
    Test-ToolVersion "Docker command" "docker" @("--version") "28.0" "See SETUP.md, Step 8."
    $engine = Get-VersionFromText (Get-ToolOutput "docker" @("version", "--format", "{{.Server.Version}}"))
    $engineText = if ($engine) { "$engine" } else { "not running" }
    Write-Result "Docker engine" ($null -ne $engine) $engineText "Start Docker Desktop and wait until the engine is running. See SETUP.md, Step 8."
    if ($engine) {
        $bytes = 0L
        [void][long]::TryParse((Get-ToolOutput "docker" @("info", "--format", "{{.MemTotal}}")), [ref]$bytes)
        $gb = [math]::Round($bytes / 1GB, 1)
        Write-Result "Docker memory" ($bytes -ge 2GB) "$gb GB" "SQL Server needs at least 2 GB. Docker normally gets about half of your RAM. Check that you have 8 GB or more, and that a .wslconfig file in your user folder doesn't set a lower limit."
    }
    Test-ToolVersion "Docker Compose" "docker" @("compose", "version") "2.0" "Compose comes with Docker Desktop. See SETUP.md, Step 8."

    # 9. Microsoft Edge
    $edge = Test-Path "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
    $edgeText = if ($edge) { "installed" } else { "not found" }
    Write-Result "Microsoft Edge" $edge $edgeText "See SETUP.md, Step 9."

    # 10. HTTPS development certificate
    $certOk = $false
    if (Get-Command dotnet -ErrorAction SilentlyContinue) {
        & dotnet dev-certs https --check --trust *> $null
        $certOk = ($LASTEXITCODE -eq 0)
    }
    $certText = if ($certOk) { "trusted" } else { "missing or not trusted" }
    Write-Result "HTTPS certificate" $certOk $certText "Run: dotnet dev-certs https --trust   Then click Yes."

    # 11. EF Core CLI
    # dotnet-ef prints its version to the error stream, so both streams are read here
    $ef = $null
    if (Get-Command dotnet -ErrorAction SilentlyContinue) {
        $ef = Get-VersionFromText (& dotnet ef --version 2>&1 | Out-String) "(?m)^\s*"
    }
    $efText = if ($ef) { "$ef" } else { "not found" }
    Write-Result "EF Core CLI" (($null -ne $ef) -and ($ef -ge [version]"10.0")) $efText "See SETUP.md, Step 11. Then open a new window."

    # 12 and 17. GitHub CLI and sign-in
    Test-ToolVersion "GitHub CLI" "gh" @("--version") "2.40" "See SETUP.md, Step 12."
    $signedIn = $false
    if (Get-Command gh -ErrorAction SilentlyContinue) {
        & gh auth status *> $null
        $signedIn = ($LASTEXITCODE -eq 0)
    }
    $signedInText = if ($signedIn) { "signed in" } else { "not signed in" }
    Write-Result "GitHub sign-in" $signedIn $signedInText "Run: gh auth login   See SETUP.md, Step 17."

    # 13. Git identity (the values are not printed)
    foreach ($key in "user.name", "user.email") {
        $isSet = (Get-ToolOutput "git" @("config", "--global", $key)) -ne ""
        $setText = if ($isSet) { "set" } else { "not set" }
        Write-Result "Git $key" $isSet $setText "See SETUP.md, Step 13."
    }
    $branch = Get-ToolOutput "git" @("config", "--global", "init.defaultBranch")
    $branchText = if ($branch) { $branch } else { "not set" }
    Write-Result "Git default branch" ($branch -eq "main") $branchText "Run: git config --global init.defaultBranch main"

    # 14 and 15. Azure tools
    Test-ToolVersion "Azure CLI" "az" @("version") "2.60" "See SETUP.md, Step 14."
    Test-ToolVersion "Azure Developer CLI" "azd" @("version") "1.10" "See SETUP.md, Step 15."

    # 16. VS Code extensions
    $wanted = @(
        "ms-dotnettools.csdevkit", "ms-dotnettools.csharp", "Angular.ng-template",
        "ms-azuretools.vscode-docker", "humao.rest-client", "esbenp.prettier-vscode",
        "dbaeumer.vscode-eslint", "EditorConfig.EditorConfig", "ms-azuretools.azure-dev",
        "ms-azuretools.vscode-azureresourcegroups", "ms-mssql.mssql"
    )
    $installed = (Get-ToolOutput "code" @("--list-extensions")) -split "\r?\n" | ForEach-Object { $_.Trim() }
    $missing = @($wanted | Where-Object { $installed -notcontains $_ })
    $extText = "$($wanted.Count - $missing.Count) of $($wanted.Count) installed"
    $extHint = "Run: " + (($missing | ForEach-Object { "code --install-extension $_" }) -join "; ")
    Write-Result "VS Code extensions" ($missing.Count -eq 0) $extText $extHint

    Write-Host ""
    if ($script:failed -eq 0) {
        Write-Host "All $($script:passed) checks passed. Your setup is complete." -ForegroundColor Green
    }
    else {
        Write-Host "$($script:passed) passed, $($script:failed) failed. Fix the first FAIL, open a new window, and run this again." -ForegroundColor Red
    }
}
finally {
    $env:NG_CLI_ANALYTICS = $oldAnalytics
    $env:WSL_UTF8 = $oldWslUtf8
}

if ($script:failed -gt 0) { exit 1 }
exit 0
