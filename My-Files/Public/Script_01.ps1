function Script_01 {
    param([string]$Path)
    if (-not (Test-Path $Path)) {
        Write-Error "Kausta ei ole!"
        return
    }
    # Võtab suvalise faili
    $file = Get-ChildItem -Path $Path | Get-Random
    if ($null -eq $file) { return }

    $now = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $ctime = $file.CreationTime.ToString("yyyy-MM-dd HH:mm:ss")
    $ext = $file.Extension.Replace(".", "")
    $parts = $file.BaseName.Replace("_", ",")
    $size = $file.Length

    # Kirjutab results.txt-sse, mis asub sten_SVL kaustas
    $line = "$now | $ctime | $($file.Name) | $parts | $ext | $size"
    Add-Content -Path "$PSScriptRoot\..\results.txt" -Value $line
    Write-Host "Lisasin: $($file.Name)"
}