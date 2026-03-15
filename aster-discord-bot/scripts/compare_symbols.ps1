param(
    [Parameter(Mandatory = $true)][string]$Symbol1,
    [Parameter(Mandatory = $true)][string]$Symbol2
)
$ErrorActionPreference = 'Stop'
function Get-Ticker([string]$symbol) {
    $s = $symbol.ToUpperInvariant()
    Invoke-RestMethod -Uri "https://fapi.asterdex.com/fapi/v3/ticker/24hr?symbol=$s" -Method Get
}
try {
    $a = Get-Ticker $Symbol1
    $b = Get-Ticker $Symbol2
    [pscustomobject]@{
        left = [pscustomobject]@{ symbol=$a.symbol; lastPrice=[decimal]$a.lastPrice; priceChangePercent=[decimal]$a.priceChangePercent; highPrice=[decimal]$a.highPrice; lowPrice=[decimal]$a.lowPrice; quoteVolume=[decimal]$a.quoteVolume }
        right = [pscustomobject]@{ symbol=$b.symbol; lastPrice=[decimal]$b.lastPrice; priceChangePercent=[decimal]$b.priceChangePercent; highPrice=[decimal]$b.highPrice; lowPrice=[decimal]$b.lowPrice; quoteVolume=[decimal]$b.quoteVolume }
    } | ConvertTo-Json -Compress -Depth 5
} catch {
    [pscustomobject]@{ success = $false; error = $_.Exception.Message } | ConvertTo-Json -Compress
    exit 1
}
