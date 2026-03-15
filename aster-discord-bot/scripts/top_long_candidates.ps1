param(
    [int]$Count = 3
)

$ErrorActionPreference = 'Stop'
$url = 'https://fapi.asterdex.com/fapi/v3/ticker/24hr'

try {
    $rows = Invoke-RestMethod -Uri $url -Method Get
    $candidates = $rows | Where-Object {
        $_.symbol -and
        $_.symbol -like '*USDT' -and
        [decimal]$_.priceChangePercent -gt 0 -and
        [decimal]$_.quoteVolume -gt 5000000
    } | Sort-Object @{Expression = { [decimal]$_.priceChangePercent }; Descending = $true }, @{Expression = { [decimal]$_.quoteVolume }; Descending = $true } | Select-Object -First $Count

    [pscustomobject]@{
        candidates = @($candidates | ForEach-Object {
            $high = [decimal]$_.highPrice
            $low = [decimal]$_.lowPrice
            $last = [decimal]$_.lastPrice
            $rangePct = if ($low -ne 0) { [math]::Round((($high - $low) / $low) * 100, 2) } else { $null }
            [pscustomobject]@{
                symbol = $_.symbol
                lastPrice = $last
                priceChangePercent = [decimal]$_.priceChangePercent
                quoteVolume = [decimal]$_.quoteVolume
                rangePercent = $rangePct
                reason = "Positive 24h momentum with strong quote volume on Aster futures"
                risk = "Momentum may fade if volume weakens or price retraces toward the lower end of the daily range"
            }
        })
    } | ConvertTo-Json -Compress -Depth 5
}
catch {
    [pscustomobject]@{ success = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress
    exit 1
}
