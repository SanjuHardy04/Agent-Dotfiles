<#
.SYNOPSIS
  Agent-Dotfiles Installer for Windows (PowerShell)
.DESCRIPTION
  Installs AI agent configurations (AGENTS.md, skills, configs) to the
  correct locations for OpenCode on Windows.
.USAGE
  iwr -useb https://raw.githubusercontent.com/BlackBlazeXXX/Agent-Dotfiles/main/install.ps1 | iex
#>

$ErrorActionPreference = "Stop"
$Repo = "https://github.com/BlackBlazeXXX/Agent-Dotfiles.git"
$CloneDir = "$env:TEMP\agent-dotfiles-$([System.DateTime]::Now.Ticks)"

# ── Colors ──────────────────────────────────────────────────────────────────
$Green = "Green"
$Yellow = "Yellow"
$Cyan = "Cyan"
$Red = "Red"

function Info  { Write-Host "[INFO]  $args" -ForegroundColor $Cyan }
function Ok    { Write-Host "[OK]    $args" -ForegroundColor $Green }
function Warn  { Write-Host "[WARN]  $args" -ForegroundColor $Yellow }
function Err   { Write-Host "[ERROR] $args" -ForegroundColor $Red }

# ── Detect OS ───────────────────────────────────────────────────────────────
$IsWSL = (Get-CimInstance -ClassName Win32_ComputerSystem).Model -match "WSL"
if ($IsWSL) {
  Info "Detected: Windows with WSL — prefer install.sh in WSL terminal"
}

# ── Set paths ────────────────────────────────────────────────────────────────
$OpenCodeDir = "$env:APPDATA\opencode"
$SkillsDir = "$OpenCodeDir\skills"

# ── Check dependencies ──────────────────────────────────────────────────────
function CheckDeps {
  $missing = $false
  if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Err "Git is required but not installed."
    Err "Download from: https://git-scm.com/download/win"
    $missing = $true
  }
  if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
    Warn "npx (Node.js) not found. Install from: https://nodejs.org/"
    Warn "OpenCode requires Node.js to run."
  }
  if ($missing) { exit 1 }
  Ok "Dependencies satisfied"
}

# ── Clone repo ──────────────────────────────────────────────────────────────
function CloneRepo {
  Info "Cloning Agent-Dotfiles..."
  git clone --depth 1 $Repo $CloneDir 2>$null
  if (-not $?) {
    Err "Failed to clone repository. Check your internet connection."
    exit 1
  }
  Ok "Repository cloned"
}

# ── Install OpenCode config ─────────────────────────────────────────────────
function InstallOpenCode {
  Info "Installing OpenCode configuration..."

  New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

  $agentsPath = Join-Path $CloneDir "opencode\AGENTS.md"
  if (Test-Path $agentsPath) {
    Copy-Item $agentsPath "$OpenCodeDir\AGENTS.md" -Force
    $lines = (Get-Content "$OpenCodeDir\AGENTS.md").Length
    Ok "AGENTS.md installed ($lines lines)"
  }

  $configPath = Join-Path $CloneDir "opencode\opencode.json"
  if (Test-Path $configPath) {
    Copy-Item $configPath "$OpenCodeDir\opencode.json" -Force
    Ok "opencode.json installed"
  }

  $configcPath = Join-Path $CloneDir "opencode\opencode.jsonc"
  if (Test-Path $configcPath) {
    Copy-Item $configcPath "$OpenCodeDir\opencode.jsonc" -Force
    Ok "opencode.jsonc installed"
  }

  # Copy skills
  $skillsSource = Join-Path $CloneDir "opencode\skills"
  if (Test-Path $skillsSource) {
    Copy-Item "$skillsSource\*" $SkillsDir -Recurse -Force
    $count = (Get-ChildItem $SkillsDir -Recurse -File).Count
    Ok "Skills installed ($count files)"
  }

  # Handle env file
  $envFile = "$OpenCodeDir\.env"
  if (-not (Test-Path $envFile)) {
    $templatePath = Join-Path $CloneDir "opencode\env.template"
    if (Test-Path $templatePath) {
      Copy-Item $templatePath $envFile -Force
      Warn "Created $envFile — OPEN IT and set your API key!"
    }
  } else {
    Ok ".env already exists, skipping"
  }
}

# ── Verify installation ─────────────────────────────────────────────────────
function VerifyInstall {
  $errors = $false
  if (-not (Test-Path "$OpenCodeDir\AGENTS.md")) {
    Err "AGENTS.md not found at $OpenCodeDir\AGENTS.md"
    $errors = $true
  }
  if (-not (Test-Path "$OpenCodeDir\opencode.json")) {
    Err "opencode.json not found"
    $errors = $true
  }
  if (-not (Test-Path $SkillsDir)) {
    Err "skills directory not found"
    $errors = $true
  }
  if (-not $errors) {
    Ok "Installation verified successfully!"
  } else {
    Warn "Some files may be missing. Check the errors above."
  }
}

# ── Cleanup ─────────────────────────────────────────────────────────────────
function Cleanup {
  if (Test-Path $CloneDir) {
    Remove-Item -Recurse -Force $CloneDir -ErrorAction SilentlyContinue
  }
  Info "Cleanup complete"
}

# ── Summary ─────────────────────────────────────────────────────────────────
function PrintSummary {
  Write-Host "`n"
  Write-Host "═══════════════════════════════════════════════" -ForegroundColor $Green
  Write-Host "  Agent-Dotfiles — Installation Complete! 🚀" -ForegroundColor $Green
  Write-Host "═══════════════════════════════════════════════" -ForegroundColor $Green
  Write-Host "`n"
  Write-Host "  Installed to:" -ForegroundColor $Cyan
  Write-Host "    OpenCode:   $OpenCodeDir"
  Write-Host "    Skills:     $SkillsDir (with gstack)"
  Write-Host "`n"
  Write-Host "  Next steps:" -ForegroundColor $Cyan
  if (-not (Test-Path $envFile) -or (Get-Item $envFile).Length -eq 0) {
    Write-Host "    ⚠️  Edit $envFile and add your API key!" -ForegroundColor $Yellow
    Write-Host "       OPENCODE_API_KEY=your_key_here"
  }
  Write-Host "`n"
  Write-Host "  To verify: opencode session → AI should read AGENTS.md"
  Write-Host "───────────────────────────────────────────────"
}

# ═════════════════════════════════════════════════════════════════════════════
# MAIN
# ═════════════════════════════════════════════════════════════════════════════
Write-Host "╔═══════════════════════════════════════════╗" -ForegroundColor $Cyan
Write-Host "║      Agent-Dotfiles Installer v1.0       ║" -ForegroundColor $Cyan
Write-Host "╚═══════════════════════════════════════════╝" -ForegroundColor $Cyan
Write-Host ""

CheckDeps
CloneRepo
InstallOpenCode
VerifyInstall
Cleanup
PrintSummary
