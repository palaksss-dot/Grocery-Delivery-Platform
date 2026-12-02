# Starts both FastAPI backend (port 8000) and Next.js frontend (port 3000) for BASKOO
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$backend = Join-Path $root "backend"
$python = Join-Path $backend ".venv\Scripts\python.exe"

Write-Host "Starting BASKOO FastAPI backend on http://localhost:8000 ..." -ForegroundColor Green
$apiProc = Start-Process -FilePath $python -ArgumentList "-m uvicorn main:app --host 0.0.0.0 --port 8000" -WorkingDirectory $backend -PassThru

Write-Host "Starting BASKOO Next.js frontend on http://localhost:3000 ..." -ForegroundColor Green
try {
    Set-Location $root
    & pnpm.cmd dev
} finally {
    if ($apiProc -and !$apiProc.HasExited) {
        Stop-Process -Id $apiProc.Id -Force
    }
}
