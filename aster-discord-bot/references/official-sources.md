# Official Aster Sources

Use these official Aster references when reasoning about this bot:

- Aster Futures API docs: https://asterdex.github.io/aster-api-website/
- Aster Build docs: https://aster.build/docs/asterchain/testnet

## Futures REST base
- https://fapi.asterdex.com

## Futures endpoints used by this skill
- GET /fapi/v3/exchangeInfo
- GET /fapi/v3/ticker/price
- GET /fapi/v3/ticker/24hr
- GET /fapi/v3/premiumIndex
- GET /fapi/v3/fundingInfo

## Rules
- Use official Aster endpoints only.
- Do not substitute Binance or any other exchange when Aster data fetch fails.
- If data is unavailable, say so clearly.
