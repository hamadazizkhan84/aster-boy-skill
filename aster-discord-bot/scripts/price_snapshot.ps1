param(
    [Parameter(Mandatory = $true)]
    [string]$Symbol
)

$ErrorActionPreference = 'Stop'
$symbol = $Symbol.ToUpperInvariant()
$priceUrl = "https://fapi.asterdex.com/fapi/v3/ticker/price?symbol=$symbol"
$tickerUrl = "https://fapi.asterdex.com/fapi/v3/ticker/24hr?symbol=$symbol"

try {
    $price = Invoke-RestMethod -Uri $priceUrl -Method Get
    $ticker = Invoke-RestMethod -Uri $tickerUrl -Method Get

    [pscustomobject]@{
        symbol = $symbol
        lastPrice = [decimal]$price.price
        priceChangePercent = [decimal]$ticker.priceChangePercent
        highPrice = [decimal]$ticker.highPrice
        lowPrice = [decimal]$ticker.lowPrice
        volume = [decimal]$ticker.volume
        quoteVolume = [decimal]$ticker.quoteVolume
    } | ConvertTo-Json -Compress
}
catch {
    [pscustomobject]@{
        success = $false
        symbol = $symbol
        error = $_.Exception.Message
    } | ConvertTo-Json -Compress
    exit 1
}
