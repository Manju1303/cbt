# Hyperledger Fabric Setup Script for Windows
# Run this script in PowerShell as Administrator

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Hyperledger Fabric Setup for Windows  " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# Check if Docker is running
Write-Host "`n[1/5] Checking Docker..." -ForegroundColor Yellow
$dockerRunning = docker info 2>$null
if (-not $dockerRunning) {
    Write-Host "ERROR: Docker is not running. Please start Docker Desktop first." -ForegroundColor Red
    Write-Host "Download Docker Desktop from: https://www.docker.com/products/docker-desktop" -ForegroundColor Gray
    exit 1
}
Write-Host "Docker is running!" -ForegroundColor Green

# Check if Git is installed
Write-Host "`n[2/5] Checking Git..." -ForegroundColor Yellow
$gitVersion = git --version 2>$null
if (-not $gitVersion) {
    Write-Host "ERROR: Git is not installed. Please install Git first." -ForegroundColor Red
    Write-Host "Download Git from: https://git-scm.com/download/win" -ForegroundColor Gray
    exit 1
}
Write-Host "Git found: $gitVersion" -ForegroundColor Green

# Create fabric-samples directory
Write-Host "`n[3/5] Setting up Fabric samples..." -ForegroundColor Yellow
$fabricDir = "$env:USERPROFILE\fabric-samples"

if (Test-Path $fabricDir) {
    Write-Host "Fabric samples directory already exists at: $fabricDir" -ForegroundColor Gray
} else {
    Write-Host "Cloning fabric-samples repository..." -ForegroundColor Gray
    git clone https://github.com/hyperledger/fabric-samples.git $fabricDir
}

# Download Fabric binaries and Docker images
Write-Host "`n[4/5] Downloading Fabric binaries and Docker images..." -ForegroundColor Yellow
Write-Host "This may take several minutes..." -ForegroundColor Gray

Set-Location $fabricDir
curl -sSL https://bit.ly/2ysbOFE | bash -s -- 2.5.0 1.5.5

# Copy chaincode to fabric-samples
Write-Host "`n[5/5] Copying chaincode to fabric-samples..." -ForegroundColor Yellow
$chaincodeSource = Split-Path -Parent $PSScriptRoot
$chaincodeSource = "$chaincodeSource\chaincode"
$chaincodeDest = "$fabricDir\asset-transfer-custom"

if (-not (Test-Path $chaincodeDest)) {
    New-Item -ItemType Directory -Path $chaincodeDest | Out-Null
}

Copy-Item -Path "$chaincodeSource\*" -Destination $chaincodeDest -Recurse -Force
Write-Host "Chaincode copied to: $chaincodeDest" -ForegroundColor Green

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "          Setup Complete!               " -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "`nNext Steps:" -ForegroundColor Yellow
Write-Host "1. Open a new terminal and navigate to:" -ForegroundColor Gray
Write-Host "   cd $fabricDir\test-network" -ForegroundColor White
Write-Host ""
Write-Host "2. Start the test network:" -ForegroundColor Gray
Write-Host "   ./network.sh up createChannel -c mychannel" -ForegroundColor White
Write-Host ""
Write-Host "3. Deploy the chaincode:" -ForegroundColor Gray
Write-Host "   ./network.sh deployCC -ccn assetTransfer -ccp ../asset-transfer-custom -ccl javascript" -ForegroundColor White
Write-Host ""
Write-Host "4. See FABRIC_COMMANDS.md for testing commands" -ForegroundColor Gray
