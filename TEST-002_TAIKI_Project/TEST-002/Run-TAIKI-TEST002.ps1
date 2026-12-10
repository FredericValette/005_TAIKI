param(
    [string]$ProjectRoot = "D:\temp\TEST-002",
    [string]$Agent       = "taiki-quality-governance",
    [string]$Prompt      = "Assess TEST-002 and produce the TAIKI Evidence Pack."
)

$ErrorActionPreference = "Stop"

# ---------------------------------------------------------------------------
# TEST-002 paths
# ---------------------------------------------------------------------------

$ProjectRoot = [System.IO.Path]::GetFullPath($ProjectRoot)

$EvidenceDir = Join-Path $ProjectRoot "10_Evidence_Pack"
$LogDir      = Join-Path $EvidenceDir "Agent_Runs"

New-Item -ItemType Directory -Force -Path $LogDir | Out-Null

$Timestamp  = Get-Date -Format "yyyyMMdd_HHmmss"

$OutputFile = Join-Path $LogDir "TEST-002-Agent-$Timestamp.txt"
$MetaFile   = Join-Path $LogDir "TEST-002-Agent-$Timestamp.json"

# ---------------------------------------------------------------------------
# Preconditions
# ---------------------------------------------------------------------------

$Copilot = Get-Command "copilot" -ErrorAction SilentlyContinue

if (-not $Copilot) {
    Write-Error "GitHub Copilot CLI 'copilot' was not found in PATH."
    exit 127
}

if (-not (Test-Path $ProjectRoot)) {
    Write-Error "TEST-002 project directory does not exist: $ProjectRoot"
    exit 2
}

# ---------------------------------------------------------------------------
# Prompt
# ---------------------------------------------------------------------------

$AgentPrompt = @"
Project: TEST-002

$Prompt

Use only information available within the TEST-002 project workspace.

Do not invent missing evidence.

Explicitly identify:
- evidence found
- evidence missing
- measurements
- thresholds
- deviations
- risks
- recommendations
- Quality Gate status

Treat missing mandatory evidence as NOT ASSESSABLE rather than PASS.

Return a concise machine-readable summary at the end.
"@

# ---------------------------------------------------------------------------
# Constrained Copilot invocation
#
# IMPORTANT:
# Adjust AvailableTools / AllowedTools to the actual tool names displayed by:
#
#     copilot help
#
# ---------------------------------------------------------------------------

$Arguments = @(
    "--agent=$Agent",
    "-p",
    $AgentPrompt,

    # Clean response suitable for capturing in a file
    "-s",

    # Agent may work only in TEST-002
    "--add-dir=$ProjectRoot",

    # Restrict tools exposed to the agent.
    # Adjust these names according to your installed Copilot CLI version.
    "--available-tools=read_file,grep,glob",

    # Pre-authorize the permitted tools so the run does not stop
    # waiting for approval.
    "--allow-tool=read_file,grep,glob"
)

Write-Host ""
Write-Host "TAIKI TEST-002 Agent Runner"
Write-Host "==========================="
Write-Host "Project : $ProjectRoot"
Write-Host "Agent   : $Agent"
Write-Host "Output  : $OutputFile"
Write-Host ""

$StartTime = Get-Date

# ---------------------------------------------------------------------------
# Execute agent
# ---------------------------------------------------------------------------

try {

    # Capture stdout while also displaying it on screen.
    #
    # The array retains the agent response so that we can write it
    # independently of PowerShell's console formatting.
    
    $AgentOutput = & copilot @Arguments 2>&1 | Tee-Object -FilePath $OutputFile

    # IMPORTANT:
    # Capture $LASTEXITCODE immediately after running copilot.
    $ExitCode = $LASTEXITCODE
}
catch {

    $ExitCode = 1

    $ErrorText = $_ | Out-String

    Add-Content `
        -Path $OutputFile `
        -Value "`nPOWERSHELL EXECUTION ERROR:`n$ErrorText"

    $AgentOutput = @($ErrorText)
}

$EndTime  = Get-Date
$Duration = $EndTime - $StartTime

# ---------------------------------------------------------------------------
# Machine-readable run metadata
# ---------------------------------------------------------------------------

$RunMetadata = [ordered]@{
    schemaVersion = "1.0"

    project = "TEST-002"
    agent   = $Agent

    started = $StartTime.ToString("o")
    ended   = $EndTime.ToString("o")

    durationSeconds = [math]::Round(
        $Duration.TotalSeconds,
        2
    )

    exitCode = $ExitCode

    success = ($ExitCode -eq 0)

    projectRoot = $ProjectRoot
    outputFile  = $OutputFile

    execution = [ordered]@{
        mode = "non-interactive"

        allowedDirectory = $ProjectRoot

        availableTools = @(
            "read_file",
            "grep",
            "glob"
        )

        allowAll = $false
    }
}

$RunMetadata |
    ConvertTo-Json -Depth 10 |
    Set-Content `
        -Path $MetaFile `
        -Encoding UTF8

# ---------------------------------------------------------------------------
# Console summary
# ---------------------------------------------------------------------------

Write-Host ""
Write-Host "=========================================="
Write-Host "TAIKI TEST-002 RUN COMPLETE"
Write-Host "=========================================="

Write-Host "Exit code : $ExitCode"
Write-Host "Duration  : $([math]::Round($Duration.TotalSeconds, 2)) sec"
Write-Host "Output    : $OutputFile"
Write-Host "Metadata  : $MetaFile"

if ($ExitCode -eq 0) {

    Write-Host ""
    Write-Host "STATUS: SUCCESS" -ForegroundColor Green
}
else {

    Write-Host ""
    Write-Host "STATUS: FAILED" -ForegroundColor Red
}

# Propagate Copilot's exit code to caller / CI pipeline.
exit $ExitCode