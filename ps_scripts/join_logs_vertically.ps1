$outputFile = Join-Path $PSScriptRoot "merged.log"

if (Test-Path $outputFile) {
    Remove-Item $outputFile
}
Get-ChildItem -Path $PSScriptRoot -Filter *.log | ForEach-Object {
    $content = Get-Content $_.FullName | Select-Object -Skip 4
    $content | Out-File -FilePath $outputFile -Append -Encoding UTF8
}
