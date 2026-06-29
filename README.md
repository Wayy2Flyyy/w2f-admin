# w2f-admin

QBox admin menu and control panel. One menu, three permission sources, server-authoritative actions, persistent bans, Discord action logging.

## Requirements

- qbx_core
- ox_lib
- oxmysql

## Install

1. Drop `w2f-admin` into your `resources` folder.
2. Add `ensure w2f-admin` to `server.cfg`, after `qbx_core`, `ox_lib`, and `oxmysql`.
3. Set your secrets as server convars (see below).
4. Configure at least one permission source in `server/sv_config.lua`.
5. Restart. The two database tables create themselves on first start. If your MySQL user has no CREATE rights, run `install.sql` by hand.

## Secrets

Keep the bot token and webhook out of the files. Set them as server convars in `server.cfg`. Use `set`, never `setr`. `setr` replicates the value to every client.

```cfg
set w2f_admin_discord_token "your-bot-token"
set w2f_admin_webhook       "https://discord.com/api/webhooks/xxx/yyy"
```

The webhook receives an embed for every executed action. Leave it empty to disable logging. Screenshots also post to this webhook, so it is required for the screenshot action.

## Permission sources

A player's effective rank is the highest-weight rank they match across all three sources. Default ranks: `mod` (10), `admin` (20), `god` (30). Edit `Config.Ranks` in `config.lua` to add or rename.

All three are configured in `server/sv_config.lua`.

### 1. Identifier grants

Highest trust. Best for owners. Map any connecting identifier to a rank.

```lua
identifiers = {
    ['license:0000...'] = 'god',
    ['discord:0000...'] = 'admin',
},
```

Supported prefixes: license, license2, discord, steam, fivem, ip, xbl, live.

### 2. ACE permissions

Integrates with txAdmin and `server.cfg` principals. A player matches a rank if `IsPlayerAceAllowed` returns true for any listed ace. Both `group.x` and bare `x` are checked, so it works regardless of how your principals are named.

```lua
ace = {
    { rank = 'god',   ace = { 'group.god',   'god'   } },
    { rank = 'admin', ace = { 'group.admin', 'admin' } },
    { rank = 'mod',   ace = { 'group.mod',   'mod'   } },
},
```

Example `server.cfg` principal:

```cfg
add_ace group.admin command allow
add_principal identifier.license:0000... group.admin
```

### 3. Discord roles

Requires a bot in your guild with the Server Members intent enabled. Role IDs are the long numeric IDs (Developer Mode, right-click role, Copy ID).

```lua
discord = {
    enabled   = true,
    botToken  = GetConvar('w2f_admin_discord_token', ''),
    guildId   = 'YOUR_GUILD_ID',
    roles = {
        ['ROLE_ID_OWNER'] = 'god',
        ['ROLE_ID_ADMIN'] = 'admin',
        ['ROLE_ID_MOD']   = 'mod',
    },
    cacheMinutes = 5,
},
```

A member's roles are cached for `cacheMinutes` to stay clear of Discord rate limits.

## Ranks and abilities

Abilities are granular capabilities. A rank only gets what its list contains. A higher rank does not inherit lower abilities automatically, list them or use `'*'`. `god` ships as `'*'` (everything). Edit `Config.Abilities` in `config.lua`.

The menu only shows controls the player's abilities permit. This is convenience only. The server re-checks rank and ability on every action, so a tampered client gains nothing.

Punitive actions (kick, ban, kill, set rank, revoke rank) require the actor to strictly outrank the target and never apply to self.

## Opening the menu

- Command: `/admin`
- Keybind: `F6` (rebind in FiveM settings: Key Bindings, FiveM)

Both are set in `config.lua`. Set either to an empty string to disable it.

## Quick commands

All commands run the same server-side checks as the menu.

| Command | Effect |
|---|---|
| `/revive [id]` | Revive (self if no id) |
| `/heal [id]` | Heal |
| `/armor [id]` | Armor |
| `/kick [id] [reason]` | Kick |
| `/ban [id] [minutes] [reason]` | Ban, 0 minutes = permanent |
| `/unban [license]` | Lift bans for a license |
| `/goto [id]` | Teleport to player |
| `/bring [id]` | Teleport player to you |
| `/freeze [id]` | Toggle freeze |
| `/kill [id]` | Kill |
| `/setjob [id] [job] [grade]` | Set job |
| `/setrank [id] [rank]` | Grant rank |
| `/revokerank [id]` | Remove rank |
| `/car [model]` | Spawn vehicle |
| `/noclip` | Toggle no-clip |
| `/tpm` | Teleport to map marker |
| `/screenshot [id]` | Screenshot a player to the webhook |

Server console only: `adminunban <license>` (license without the `license:` prefix).

## Rank persistence

`SvConfig.PersistRanks = true` stores ranks granted from the Permissions tab in the database and reapplies them on join, treated as an identifier grant. Survives restart.

`SvConfig.SyncAce = true` also calls qbx_core `AddPermission` / `RemovePermission` when you grant or revoke, so other QBox commands gated by `group.x` respect the rank. The QBox side is runtime only. The w2f database store is what survives a restart.

## Bans

Bans are stored in `w2f_admin_bans` and checked on connect during a deferral, before the player loads. `SvConfig.Bans.matchIdentifiers` controls which identifiers are recorded and matched. `license` is the reliable one. `ip` can false-positive on shared connections. Set the appeal text in `SvConfig.Bans.appealText`.

## Optional hooks

- `Config.ReviveHook` fires your medical script's revive event alongside the native revive. Leave nil to skip. Native revive runs either way, so there is no hard dependency on an ambulance script.
- `Config.ScreenshotResource` names the screenshot resource (`screenshot-basic` by default). The screenshot action disables itself if that resource is not started.

## Files

```
config.lua              shared, non-secret policy and menu layout
shared/perms.lua        rank weight, ability checks, expansion
client/abilities.lua    visual and gameplay effects
client/main.lua         menu lifecycle, NUI bridge, commands
server/sv_config.lua    server-only sources and secrets
server/permissions.lua  resolves the three sources to one rank
server/actions.lua      single authoritative action entry point
server/bans.lua         persistent bans and connect gate
server/logs.lua         Discord action logging
server/main.lua         DB init, player list, callbacks
html/                   custom NUI
```

Author: W2F / Sonar Development
