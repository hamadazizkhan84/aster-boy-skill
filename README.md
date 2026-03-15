# Aster Boy

Aster Boy is an OpenClaw skill package for a Discord-based Aster assistant that uses official Aster Futures API data and official Aster resources for market insights, onboarding, and education.

## What It Does

Aster Boy supports these commands in Discord when the bot is mentioned:

- `start`
- `commands`
- `guide`
- `price <symbol>`
- `scan`
- `market`
- `funding <symbol>`
- `longs`
- `shorts`
- `compare <symbol1> <symbol2>`
- `explain <topic> [symbol]`

## Core Features

- Live Aster futures price snapshots
- Funding and sentiment checks
- Market scans for movers
- Quick market overview
- Top 3 long candidates
- Top 3 short candidates
- Side-by-side symbol comparison
- Aster-focused explain mode
- Official-resource onboarding guide

## Data Policy

Aster Boy is designed to use:

- Official Aster Futures API endpoints
- Official Aster documentation and ecosystem links

It should not substitute generic market commentary when data fetches fail.

## Official Aster Sources

- Aster Futures API docs: [https://asterdex.github.io/aster-api-website/](https://asterdex.github.io/aster-api-website/)
- Aster Build docs: [https://aster.build/docs/asterchain/testnet](https://aster.build/docs/asterchain/testnet)
- AsterDex: [https://www.asterdex.com/](https://www.asterdex.com/)
- Aster Build: [https://aster.build/](https://aster.build/)
- Join AsterBuild: [https://aster.build/join](https://aster.build/join)

## Package Contents

- `aster-discord-bot/SKILL.md` - main skill definition and behavior rules
- `aster-discord-bot/references/official-sources.md` - official Aster API/docs references used by the skill
- `aster-discord-bot/scripts/price_snapshot.ps1` - live futures price snapshot
- `aster-discord-bot/scripts/market_scan.ps1` - top gainers and losers
- `aster-discord-bot/scripts/market_overview.ps1` - quick market overview
- `aster-discord-bot/scripts/funding_check.ps1` - funding and sentiment lookup
- `aster-discord-bot/scripts/top_long_candidates.ps1` - top long candidates
- `aster-discord-bot/scripts/top_short_candidates.ps1` - top short candidates
- `aster-discord-bot/scripts/compare_symbols.ps1` - pair comparison

## Platform Support

This package is currently:

- Windows-ready
- built around PowerShell `.ps1` scripts
- tested with OpenClaw on Windows

Linux may be possible with adaptation, but this package is not yet documented or tested as a fully cross-platform release.

## Installation

Copy the `aster-discord-bot` folder into your OpenClaw workspace skills directory:

```text
<your-openclaw-workspace>\skills\aster-discord-bot
```

Example on Windows:

```text
C:\Users\<your-user>\.openclaw\workspace\skills\aster-discord-bot
```

After copying the skill:

1. Restart the OpenClaw gateway.
2. Refresh the Discord bot session if needed.
3. In Discord, mention the bot and ask it to read the latest skill file.

Example refresh prompt:

```text
@Aster Boy read the latest version of:
C:\Users\<your-user>\.openclaw\workspace\skills\aster-discord-bot\SKILL.md

Use the updated version from now on.
```

## Example Usage

```text
@Aster Boy start
@Aster Boy commands
@Aster Boy guide
@Aster Boy price BTCUSDT
@Aster Boy funding BTCUSDT
@Aster Boy scan
@Aster Boy market
@Aster Boy longs
@Aster Boy shorts
@Aster Boy compare BTCUSDT ETHUSDT
@Aster Boy explain funding BTCUSDT
```

## Discord Setup Notes

- Mention-only mode is recommended.
- Keep the bot limited to a private test server or trusted users during beta.
- Use only the curated commands above for the cleanest behavior.

## Security Notes

This package is intended to be shareable and should not include:

- OpenAI API keys
- Discord bot tokens
- local OpenClaw config files
- chat transcripts or session exports

The included `SKILL.md` contains a security policy that tells Aster Boy to refuse requests for secrets, local files, config, logs, and runtime details.

## Current Status

This package is best described as a working beta:

- core market features are working
- onboarding and guide flows are usable
- security policy is in place
- Discord bot usage is functioning

Further polish can still improve formatting and response consistency.

