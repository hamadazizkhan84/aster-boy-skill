param([int]$Count = 3)
$ErrorActionPreference = 'Stop'
$url = 'https://fapi.asterdex.com/fapi/v3/ticker/24hr'
try {
    $rows = Invoke-RestMethod -Uri $url -Method Get
    $candidates = $rows | Where-Object {
        $_.symbol -and $_.symbol -like '*USDT' -and [decimal]$_.priceChangePercent -lt 0 -and [decimal]$_.quoteVolume -gt 5000000
    } | Sort-Object @{Expression = { [decimal]$_.priceChangePercent }; Descending = $false }, @{Expression = { [decimal]$_.quoteVolume }; Descending = $true } | Select-Object -First $Count
    [pscustomobject]@{
        candidates = @($candidates | ForEach-Object {
            $high = [decimal]$_.highPrice; $low = [decimal]$_.lowPrice
            $rangePct = if ($low -ne 0) { [math]::Round((($high - $low) / $low) * 100, 2) } else { $null }
            [pscustomobject]@{
                symbol = $_.symbol
                lastPrice = [decimal]$_.lastPrice
                priceChangePercent = [decimal]$_.priceChangePercent
                quoteVolume = [decimal]$_.quoteVolume
                rangePercent = $rangePct
                reason = 'Negative 24h momentum with strong quote volume on Aster futures'
                risk = 'A short setup can fail quickly if buyers step in and momentum reverses'
            }
        })
    } | ConvertTo-Json -Compress -Depth 5
} catch {
    [pscustomobject]@{ success = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress
    exit 1
}
