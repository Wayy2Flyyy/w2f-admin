--[[
    w2f-admin — shared config (NON-SECRET)

    Loaded on BOTH client and server. Never put tokens, webhook URLs, identifier
    lists or Discord role maps here. Those live in server/sv_config.lua so they
    never reach the client. This file is presentation + policy only.
]]

Config = {}

-- Open the menu with this command. Empty string disables the command.
Config.Command = 'admin'

-- Default keybind (player can rebind in FiveM settings). Empty string disables.
Config.Keybind = 'F6'

-- ox_lib notify position for menu feedback.
Config.NotifyPosition = 'top-right'

------------------------------------------------------------------------------
-- RANKS
-- weight orders power. Highest weight a player qualifies for (across every
-- source) becomes their effective rank. label/color drive the UI only.
------------------------------------------------------------------------------
Config.Ranks = {
    mod = {
        label  = 'Moderator',
        weight = 10,
        color  = '#3FB6FF',
    },
    admin = {
        label  = 'Administrator',
        weight = 20,
        color  = '#2E6BFF',
    },
    god = {
        label  = 'Owner',
        weight = 30,
        color  = '#7C5CFF',
    },
}

------------------------------------------------------------------------------
-- ABILITIES PER RANK
-- The server checks these before running any action. '*' grants everything.
-- A higher rank does NOT auto-inherit lower abilities, list them explicitly
-- (or use '*'). Keeps the grant surface obvious and auditable.
------------------------------------------------------------------------------
Config.Abilities = {
    mod = {
        'noclip', 'spectate', 'freeze', 'heal', 'armor', 'revive',
        'teleport', 'goto', 'bring', 'view_ids', 'spawn_vehicle',
        'fix_vehicle', 'clean_vehicle', 'delete_vehicle', 'kick', 'slap',
    },
    admin = {
        'noclip', 'godmode', 'invisible', 'spectate', 'freeze', 'heal',
        'armor', 'revive', 'teleport', 'goto', 'bring', 'view_ids',
        'spawn_vehicle', 'fix_vehicle', 'clean_vehicle', 'delete_vehicle',
        'kick', 'ban', 'unban', 'slap', 'kill', 'set_job', 'give_money',
        'give_weapon', 'set_weather', 'set_time', 'blackout', 'announce',
        'screenshot',
    },
    god = { '*' },
}

-- Full catalogue. Used to validate config and build the menu. Every ability
-- referenced above or in the menu below must appear here.
Config.AbilityList = {
    'noclip', 'godmode', 'invisible', 'spectate', 'freeze', 'heal', 'armor',
    'revive', 'teleport', 'goto', 'bring', 'spawn_vehicle', 'fix_vehicle',
    'clean_vehicle', 'delete_vehicle', 'kick', 'ban', 'unban', 'kill', 'slap',
    'set_job', 'give_money', 'give_weapon', 'view_ids', 'set_weather',
    'set_time', 'blackout', 'announce', 'set_rank',
    'screenshot',
}

------------------------------------------------------------------------------
-- MENU LAYOUT
-- Drives the NUI. The client only renders/enables a control if the player's
-- ability set (sent by the server) contains its `ability`. Re-validated
-- server-side regardless, so a tampered client gains nothing.
--
-- kind:
--   'toggle' — on/off state tracked client-side, server applies effect
--   'action' — fire-and-forget
--   'input'  — opens an in-menu modal built from `inputs`, then fires
-- target:
--   'self'   — affects the admin
--   'server' — affects the world / all players
--   (player actions live in Config.PlayerActions)
------------------------------------------------------------------------------
Config.Tabs = {
    { id = 'self',    label = 'Self',        icon = 'user'   },
    { id = 'players', label = 'Players',     icon = 'users'  },
    { id = 'server',  label = 'Server',      icon = 'server' },
    { id = 'perms',   label = 'Permissions', icon = 'shield' },
}

Config.SelfActions = {
    { id = 'noclip',         label = 'No-clip',        icon = 'ghost',    ability = 'noclip',         target = 'self', kind = 'toggle' },
    { id = 'godmode',        label = 'God mode',       icon = 'heart',    ability = 'godmode',        target = 'self', kind = 'toggle' },
    { id = 'invisible',      label = 'Invisible',      icon = 'eye-off',  ability = 'invisible',      target = 'self', kind = 'toggle' },
    { id = 'heal',           label = 'Heal',           icon = 'plus',     ability = 'heal',           target = 'self', kind = 'action' },
    { id = 'armor',          label = 'Armor',          icon = 'shield',   ability = 'armor',          target = 'self', kind = 'action' },
    { id = 'fix_vehicle',    label = 'Fix vehicle',    icon = 'wrench',   ability = 'fix_vehicle',    target = 'self', kind = 'action' },
    { id = 'clean_vehicle',  label = 'Clean vehicle',  icon = 'sparkle',  ability = 'clean_vehicle',  target = 'self', kind = 'action' },
    { id = 'delete_vehicle', label = 'Delete vehicle', icon = 'trash',    ability = 'delete_vehicle', target = 'self', kind = 'action' },
    { id = 'tp_marker',      label = 'TP to marker',   icon = 'pin',      ability = 'teleport',       target = 'self', kind = 'action' },
    { id = 'view_ids',       label = 'Player IDs',     icon = 'id',       ability = 'view_ids',       target = 'self', kind = 'toggle' },
    {
        id = 'spawn_vehicle', label = 'Spawn vehicle', icon = 'car', ability = 'spawn_vehicle',
        target = 'self', kind = 'input',
        inputs = {
            { key = 'model', label = 'Model', type = 'text', placeholder = 'adder', required = true },
        },
    },
}

-- Shown in the slide-out panel after selecting a player in the Players tab.
Config.PlayerActions = {
    { id = 'goto',     label = 'Go to',     icon = 'arrow-right', ability = 'goto',     kind = 'action' },
    { id = 'bring',    label = 'Bring',     icon = 'arrow-left',  ability = 'bring',    kind = 'action' },
    { id = 'spectate', label = 'Spectate',  icon = 'eye',         ability = 'spectate', kind = 'toggle' },
    { id = 'freeze',   label = 'Freeze',    icon = 'snowflake',   ability = 'freeze',   kind = 'toggle' },
    { id = 'heal',     label = 'Heal',      icon = 'plus',        ability = 'heal',     kind = 'action' },
    { id = 'revive',   label = 'Revive',    icon = 'heart',       ability = 'revive',   kind = 'action' },
    { id = 'armor',    label = 'Armor',     icon = 'shield',      ability = 'armor',    kind = 'action' },
    { id = 'slap',     label = 'Slap',      icon = 'hand',        ability = 'slap',     kind = 'action' },
    { id = 'kill',     label = 'Kill',      icon = 'skull',       ability = 'kill',     kind = 'action', confirm = true },
    { id = 'screenshot', label = 'Screenshot', icon = 'camera',   ability = 'screenshot', kind = 'action' },
    {
        id = 'kick', label = 'Kick', icon = 'door', ability = 'kick', kind = 'input', confirm = true,
        inputs = {
            { key = 'reason', label = 'Reason', type = 'text', placeholder = 'Reason', required = true },
        },
    },
    {
        id = 'ban', label = 'Ban', icon = 'gavel', ability = 'ban', kind = 'input', confirm = true,
        inputs = {
            { key = 'reason',   label = 'Reason', type = 'text', placeholder = 'Reason', required = true },
            { key = 'duration', label = 'Minutes (0 = permanent)', type = 'number', default = 0, min = 0 },
        },
    },
    {
        id = 'set_job', label = 'Set job', icon = 'briefcase', ability = 'set_job', kind = 'input',
        inputs = {
            { key = 'job',   label = 'Job name', type = 'text', placeholder = 'police', required = true },
            { key = 'grade', label = 'Grade', type = 'number', default = 0, min = 0 },
        },
    },
    {
        id = 'give_money', label = 'Give money', icon = 'cash', ability = 'give_money', kind = 'input',
        inputs = {
            { key = 'account', label = 'Account', type = 'select', options = { 'cash', 'bank' }, default = 'bank' },
            { key = 'amount',  label = 'Amount', type = 'number', default = 1000, min = 1 },
        },
    },
    {
        id = 'give_weapon', label = 'Give weapon', icon = 'crosshair', ability = 'give_weapon', kind = 'input',
        inputs = {
            { key = 'weapon', label = 'Weapon hash', type = 'text', placeholder = 'WEAPON_PISTOL', required = true },
            { key = 'ammo',   label = 'Ammo', type = 'number', default = 250, min = 0 },
        },
    },
}

Config.ServerActions = {
    {
        id = 'announce', label = 'Announce', icon = 'megaphone', ability = 'announce',
        target = 'server', kind = 'input',
        inputs = {
            { key = 'message', label = 'Message', type = 'text', placeholder = 'Server restart in 10 min', required = true },
        },
    },
    {
        id = 'set_weather', label = 'Set weather', icon = 'cloud', ability = 'set_weather',
        target = 'server', kind = 'input',
        inputs = {
            { key = 'weather', label = 'Weather', type = 'select', options = nil }, -- filled from Config.Weather at runtime
        },
    },
    {
        id = 'set_time', label = 'Set time', icon = 'clock', ability = 'set_time',
        target = 'server', kind = 'input',
        inputs = {
            { key = 'hour',   label = 'Hour',   type = 'number', default = 12, min = 0, max = 23 },
            { key = 'minute', label = 'Minute', type = 'number', default = 0,  min = 0, max = 59 },
        },
    },
    { id = 'blackout', label = 'Toggle blackout', icon = 'power', ability = 'blackout', target = 'server', kind = 'toggle' },
}

------------------------------------------------------------------------------
-- PRESETS
------------------------------------------------------------------------------
Config.Weather = {
    'CLEAR', 'EXTRASUNNY', 'CLOUDS', 'OVERCAST', 'RAIN', 'CLEARING',
    'THUNDER', 'SMOG', 'FOGGY', 'XMAS', 'SNOWLIGHT', 'BLIZZARD', 'NEUTRAL',
}

-- Optional ambulance hook fired on revive, for servers that want their medical
-- script to do the heavy lifting. Native revive runs regardless. Leave nil to
-- skip. Example: { event = 'hospital:client:Revive' }
Config.ReviveHook = nil

-- Screenshot needs the `screenshot-basic` resource. Disabled if missing.
Config.ScreenshotResource = 'screenshot-basic'
