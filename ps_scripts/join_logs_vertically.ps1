$skipHead = 5
$skipTail = 3

$outputFile = Join-Path $PSScriptRoot "merged.log"

if (Test-Path $outputFile) {
    Remove-Item $outputFile
}

Get-ChildItem -Path $PSScriptRoot -Filter *.log |
    Where-Object { $_.FullName -ne $outputFile } |
    ForEach-Object {
        $lines = Get-Content $_.FullName
        $total = $lines.Count

        if ($total -gt ($skipHead + $skipTail)) {
            $lines | Select-Object -Skip $skipHead -First ($total - $skipHead - $skipTail) |
                Out-File -FilePath $outputFile -Append -Encoding UTF8
        }
    }
