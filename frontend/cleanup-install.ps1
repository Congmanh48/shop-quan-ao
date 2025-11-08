Write-Host "=== Cleaning up node_modules ===" -ForegroundColor Yellow

# Create empty temp directory
Write-Host "Creating temp directory..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path "empty_temp" | Out-Null

# Use robocopy to quickly delete node_modules
if (Test-Path "node_modules") {
    Write-Host "Deleting node_modules (this may take a moment)..." -ForegroundColor Cyan
    robocopy empty_temp node_modules /MIR /NFL /NDL /NJH /NJS /nc /ns /np | Out-Null
    Remove-Item -Recurse -Force node_modules -ErrorAction SilentlyContinue
}

# Remove temp directory
Remove-Item -Recurse -Force empty_temp -ErrorAction SilentlyContinue

# Remove package-lock.json
if (Test-Path "package-lock.json") {
    Write-Host "Removing package-lock.json..." -ForegroundColor Cyan
    Remove-Item package-lock.json -Force
}

Write-Host "`n=== Installing dependencies ===" -ForegroundColor Yellow
Write-Host "Running: npm install --legacy-peer-deps" -ForegroundColor Cyan
npm install --legacy-peer-deps

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n=== Installation complete! ===" -ForegroundColor Green
    Write-Host "You can now run: npm start" -ForegroundColor Green
} else {
    Write-Host "`n=== Installation failed ===" -ForegroundColor Red
    Write-Host "Please check the error messages above" -ForegroundColor Red
}
