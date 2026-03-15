param(
    [int]$Top = 10
)

$ErrorActionPreference = 'Stop'
$url = 'https://fapi.asterdex.com/fapi/v3/ticker/24hr'

try {
    $rows = Invoke-RestMethod -Uri $url -Method Get
    $filtered = $rows | Where-Object {
        $_.symbol -and
        $_.symbol -like '*USDT' -and
        [decimal]$_.quoteVolume -gt 1000000
    }

    $gainers = $filtered | Sort-Object { [decimal]$_.priceChangePercent } -Descending | Select-Object -First $Top
    $losers = $filtered | Sort-Object { [decimal]$_.priceChangePercent } | Select-Object -First $Top

    [pscustomobject]@{
        gainers = @($gainers | ForEach-Object {
            [pscustomobject]@{
                symbol = $_.symbol
                lastPrice = [decimal]$_.lastPrice
                priceChangePercent = [decimal]$_.priceChangePercent
                quoteVolume = [decimal]$_.quoteVolume
            }
        })
        losers = @($losers | ForEach-Object {
            [pscustomobject]@{
                symbol = $_.symbol
                lastPrice = [decimal]$_.lastPrice
                priceChangePercent = [decimal]$_.priceChangePercent
                quoteVolume = [decimal]$_.quoteVolume
            }
        })
    } | ConvertTo-Json -Compress -Depth 5
}
catch {
    [pscustomobject]@{ success = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress
    exit 1
}
