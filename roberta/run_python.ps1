# PowerShell script to run Python scripts with the specified Python path
# Usage: .\run_python.ps1 <script_name> [arguments]

param(
    [Parameter(Mandatory=$true)]
    [string]$Script,
    
    [Parameter(ValueFromRemainingArguments=$true)]
    [string[]]$Arguments
)

$PythonPath = "C:\Users\svijapur\AppData\Local\Programs\Python\Python314\python.exe"

if (-not (Test-Path $PythonPath)) {
    Write-Host "Error: Python not found at $PythonPath" -ForegroundColor Red
    exit 1
}

Write-Host "Using Python: $PythonPath" -ForegroundColor Green

if (-not (Test-Path $Script)) {
    Write-Host "Error: Script not found: $Script" -ForegroundColor Red
    exit 1
}

# Run the script with arguments
& $PythonPath $Script $Arguments

