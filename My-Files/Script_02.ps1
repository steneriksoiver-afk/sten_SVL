function Script_02 {
    $resPath = "$PSScriptRoot\..\results.txt"
    if (-not (Test-Path $resPath)) { Write-Host "results.txt puudub!"; return }

    $data = Get-Content $resPath | ForEach-Object {
        $p = $_.Split("|").Trim()
        if ($p.Count -ge 6) {
            [PSCustomObject]@{
                Month = $p[1].Substring(0, 7)
                Size  = [int]$p[5]
            }
        }
    }

    $stats = $data | Group-Object Month | Select-Object Name, Count, @{Name="TotalSize"; Expression={($_.Group | Measure-Object Size -Sum).Sum}}
    
    $stats | Format-Table @{Label="Kuu"; Expression={$_.Name}}, Count, TotalSize
}