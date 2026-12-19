# Flop Twitch Giveaway (Fabric, Minecraft 26.3, client-side)

This branch (`mc-26.3`) is the Minecraft 26.3 version. The 1.21.11 version is on `main`.

On-stream DonutSMP giveaways from Twitch chat. Viewers type `!flop` to enter with their Twitch name. If their Minecraft name is different: `!flop Steve` (Java) or `!flop .Gamertag` (Bedrock). One entry per viewer and one per name.

## Build the .jar
Push this folder to a GitHub repo -> Actions tab -> "Build" -> download the `flop-twitch-giveaway` artifact.
Or locally: `./gradlew build` -> `build/libs/flop-twitch-giveaway-1.0.0.jar`. Needs Fabric API in your mods folder.

## Use
- Press **O** (rebindable in Controls) to open the menu.
- **Connections**: type your Twitch channel name -> Connect. No login needed (read-only chat).
- **Streamlabs** (optional): Edit -> paste your *Socket API token* (streamlabs.com -> Settings -> API Settings -> API Tokens) -> Connect.
  Shows donations/subs/bits/raids in the activity feed; donations whose message contains `!flop` can enter too (toggle).
- **Mode**: Timer (countdown, rolls automatically) or Raffle (no timer: entries stay open until you press **Roll**).
- **Giveaway**: set Prize, Duration (+/- or 1m/3m/5m/10m), Winners (1-20), Subs only -> Start.
- Countdown card shows on your HUD (top centre) with entries + live "+ Name entered". Last 5 seconds tick.
- When time runs out the wheel opens and spins; with several winners it spins once per winner.
  Afterwards: **Reroll last** (winner not online), **Copy names**, **Done**.
- Hover an entry in the list -> **remove** to disqualify it.
- Accent colour dots + HUD toggle in the top-right of the menu. Settings save to `config/flopgiveaway.json`.

Java names: `!flop Steve`. Bedrock names: `!flop .Gamertag` (spaces become `_`, like Geyser/Floodgate).
If a viewer types their name wrong, they just type `!flop <name>` again: their old entry is replaced (same spot in the list). A name can only belong to one viewer and each viewer has one name. `floplingg` and `.floplingg` count as the same player, so two accounts entering them become one entry (the first). Viewers you remove can enter again.
 Bot commands like !discord, !uptime are ignored.
