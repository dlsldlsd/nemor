param(
    [string]$Port = "COM3",
    [string]$RepoUrl = "https://dlsldlsd.github.io/nemor"
)

$BinUrl = "$RepoUrl/nemor_full.bin"
$BinPath = "$env:TEMP\nemor_full.bin"

Write-Host "Downloading NEMOR..." -ForegroundColor Green
Invoke-WebRequest -Uri $BinUrl -OutFile $BinPath

Write-Host "Flashing $Port..." -ForegroundColor Green
esptool --port $Port write_flash 0x0 $BinPath

Write-Host "Done! NEMOR 0.1 (beta) installed." -ForegroundColor Green
