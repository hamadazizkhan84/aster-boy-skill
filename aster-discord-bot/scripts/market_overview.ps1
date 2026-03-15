$ErrorActionPreference = 'Stop'
$url = 'https://fapi.asterdex.com/fapi/v3/ticker/24hr'
try {
    $rows = Invoke-RestMethod -Uri $url -Method Get
    $filtered = $rows | Where-Object { $_.symbol -and $_.symbol -like '*USDT' -and [decimal]$_.quoteVolume -gt 1000000 }
    $gainers = $filtered | Sort-Object { [decimal]$_.priceChangePercent } -Descending | Select-Object -First 3
    $losers = $filtered | Sort-Object { [decimal]$_.priceChangePercent } | Select-Object -First 3
    $avg = [math]::Round((($filtered | Measure-Object -Property priceChangePercent -Average).Average),3)
    [pscustomobject]@{
        avgChangePercent = $avg
        gainers = @($gainers | ForEach-Object { [pscustomobject]@{ symbol=$_.symbol; change=[decimal]$_.priceChangePercent; lastPrice=[decimal]$_.lastPrice } })
        losers = @($losers | ForEach-Object { [pscustomobject]@{ symbol=$_.symbol; change=[decimal]$_.priceChangePercent; lastPrice=[decimal]$_.lastPrice } })
    } | ConvertTo-Json -Compress -Depth 5
} catch {
    [pscustomobject]@{ success = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress
    exit 1
}
