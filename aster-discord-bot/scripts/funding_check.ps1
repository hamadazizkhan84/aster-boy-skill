param(
    [Parameter(Mandatory = $true)]
    [string]$Symbol
)

$ErrorActionPreference = 'Stop'
$symbol = $Symbol.ToUpperInvariant()
$premiumUrl = "https://fapi.asterdex.com/fapi/v3/premiumIndex?symbol=$symbol"
$fundingInfoUrl = "https://fapi.asterdex.com/fapi/v3/fundingInfo?symbol=$symbol"

try {
    $premium = Invoke-RestMethod -Uri $premiumUrl -Method Get
    $fundingInfo = Invoke-RestMethod -Uri $fundingInfoUrl -Method Get

    [pscustomobject]@{
        symbol = $symbol
        markPrice = [decimal]$premium.markPrice
        indexPrice = [decimal]$premium.indexPrice
        lastFundingRate = [decimal]$premium.lastFundingRate
        nextFundingTime = $premium.nextFundingTime
        fundingIntervalHours = if ($fundingInfo) { $fundingInfo[0].fundingIntervalHours } else { $null }
        fundingFeeCap = if ($fundingInfo) { $fundingInfo[0].fundingFeeCap } else { $null }
        fundingFeeFloor = if ($fundingInfo) { $fundingInfo[0].fundingFeeFloor } else { $null }
    } | ConvertTo-Json -Compress -Depth 5
}
catch {
    [pscustomobject]@{ success = $false; symbol = $symbol; error = $_.Exception.Message } | ConvertTo-Json -Compress
    exit 1
}
