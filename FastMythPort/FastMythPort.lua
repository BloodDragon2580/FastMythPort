local myName, me = ...
local L = me.L
local _, core = ...
core.FastMythPort = {}
local FastMythPort = core.FastMythPort
core.sourceOrder = {
    L["The Burning Crusade"],
    L["Wrath of the Lich King"],
    L["Cataclysm"],
    L["Mists of Pandaria"],
    L["Warlords of Draenor"],
    L["Legion"],
    L["Battle for Azeroth"],
    L["Shadowlands"],
    L["Dragonflight"],
    L["War Within"],
    L["Midnight"],
    L["Shadowlands Raids"],
    L["Dragonflight Raids"],
    L["War Within Raids"]
}

FastMythPort[L["The Burning Crusade"]] = {}

FastMythPort[L["Wrath of the Lich King"]] = {
    {id = 1254555, name = 'Path of Unyielding Blight', unobtainable = false}
}

FastMythPort[L["Cataclysm"]] = {
    {id = 410080, name = 'Path of Wind\'s Domain', unobtainable = false},
    {id = 424142, name = 'Path of the Tidehunter', unobtainable = false},
    {id = 445424, name = 'Path of the Twilight Fortress', unobtainable = false}
}

FastMythPort[L["Mists of Pandaria"]] = {
    {id = 131204, name = 'Path of the Jade Serpent', unobtainable = false},
    {id = 131206, name = 'Path of the Shado-Pan', unobtainable = false},
    {id = 131222, name = 'Path of the Mogu King', unobtainable = false},
    {id = 131225, name = 'Path of the Setting Sun', unobtainable = false},
    {id = 131228, name = 'Path of the Black Ox', unobtainable = false},
    {id = 131205, name = 'Path of the Stout Brew', unobtainable = false},
    {id = 131232, name = 'Path of the Necromancer', unobtainable = false},
    {id = 131231, name = 'Path of the Scarlet Blade', unobtainable = false},
    {id = 131229, name = 'Path of the Scarlet Mitre', unobtainable = false}
}

FastMythPort[L["Warlords of Draenor"]] = {
    {id = 159899, name = 'Path of the Crescent Moon', unobtainable = false},
    {id = 159902, name = 'Path of the Burning Mountain', unobtainable = false},
    {id = 159895, name = 'Path of the Bloodmaul', unobtainable = false},
    {id = 159897, name = 'Path of the Vigilant', unobtainable = false},
    {id = 159901, name = 'Path of the Verdant', unobtainable = false},
    {id = 159900, name = 'Path of the Dark Rail', unobtainable = false},
    {id = 159896, name = 'Path of the Iron Prow', unobtainable = false},
    {id = 1254557, alternateIds = {159898}, name = 'Path of the Crowning Pinnacle', unobtainable = false}
}

FastMythPort[L["Legion"]] = {
    {id = 373262, name = 'Path of the Fallen Guardian', unobtainable = false},
    {id = 393764, name = 'Path of Proven Worth', unobtainable = false},
    {id = 393766, name = 'Path of the Grand Magistrix', unobtainable = false},
    {id = 410078, name = 'Path of the Earth-Warder', unobtainable = false},
    {id = 424153, name = 'Path of Ancient Horrors', unobtainable = false},
    {id = 424163, name = 'Path of the Nightmare Lord', unobtainable = false},
    {id = 1254551, name = 'Path of Dark Dereliction', unobtainable = false}
}

FastMythPort[L["Battle for Azeroth"]] = {
    {id = 373274, name = 'Path of the Scrappy Prince', unobtainable = false},
    {id = 410071, name = 'Path of the Freebooter', unobtainable = false},
    {id = 410074, name = 'Path of Festering Rot', unobtainable = false},
    {id = 424167, name = 'Path of Heart\'s Bane', unobtainable = false},
    {id = 424187, name = 'Path of the Golden Tomb', unobtainable = false},
    {id = 445418, name = 'Path of the Besieged Harbor', faction = 'Alliance', unobtainable = false},
    {id = 464256, name = 'Path of the Besieged Harbor', faction = 'Horde', unobtainable = false},
    {id = 467553, name = 'Path of the Azerite Refinery', faction = 'Alliance', unobtainable = false},
    {id = 467555, name = 'Path of the Azerite Refinery', faction = 'Horde', unobtainable = false},
    {id = 1286828, name = 'Path of the Devoted', unobtainable = false}, -- Temple of Sethraliss
    {id = 1286831, name = 'Path of the Golden King', unobtainable = false} -- King's Rest
}

FastMythPort[L["Shadowlands"]] = {
    {id = 354464, name = 'Path of the Misty Forest', unobtainable = false},
    {id = 354467, name = 'Path of the Undefeated', unobtainable = false},
    {id = 354465, name = 'Path of the Sinful Soul', unobtainable = false},
    {id = 354466, name = 'Path of the Ascendant', unobtainable = false},
    {id = 354468, name = 'Path of the Scheming Loa', unobtainable = false},
    {id = 354469, name = 'Path of the Stone Warden', unobtainable = false},
    {id = 354462, name = 'Path of the Courageous', unobtainable = false},
    {id = 354463, name = 'Path of the Plagued', unobtainable = false},
    {id = 367416, name = 'Path of the Streetwise Merchant', unobtainable = false}
}

FastMythPort[L["Dragonflight"]] = {
    {id = 393279, name = 'Path of Arcane Secrets', unobtainable = false},
    {id = 393256, name = 'Path of the Clutch Defender', unobtainable = false},
    {id = 393273, name = 'Path of the Draconic Diploma', unobtainable = false},
    {id = 393262, name = 'Path of the Windswept Plains', unobtainable = false},
    {id = 393283, name = 'Path of the Titanic Reservoir', unobtainable = false},
    {id = 393222, name = 'Path of the Watchers Legacy', unobtainable = false},
    {id = 393276, name = 'Path of the Obsidian Hoard', unobtainable = false},
    {id = 393267, name = 'Path of the Rotting Woods', unobtainable = false},
    {id = 424197, name = 'Path of Twisted Time', unobtainable = false}
}

FastMythPort[L["War Within"]] = {
    {id = 445416, name = 'Path of Nerubian Ascension', unobtainable = false},
    {id = 445417, name = 'Path of the Ruined City', unobtainable = false},
    {id = 445269, name = 'Path of the Corrupted Foundry', unobtainable = false},
    {id = 445414, name = 'Path of the Arathi Flagship', unobtainable = false},
    {id = 445443, name = 'Path of the Fallen Stormriders', unobtainable = false},
    {id = 445441, name = 'Path of the Warding Candles', unobtainable = false},
    {id = 445440, name = 'Path of the Flaming Brewery', unobtainable = false},
    {id = 445444, name = 'Path of the Light\'s Reverence', unobtainable = false},
    {id = 1216786, name = 'Path of the Circuit Breaker', unobtainable = false},
    {id = 1237215, name = 'Path of the Eco-Dome', unobtainable = false}
}

FastMythPort[L["Midnight"]] = {
    {id = 1254572, name = 'Path of Devoted Magistry', unobtainable = false},
    {id = 1254559, name = 'Path of Cavernous Depths', unobtainable = false},
    {id = 1254563, name = 'Path of the Fractured Core', unobtainable = false},
    {id = 1254400, name = 'Path of the Windrunners', unobtainable = false},
    {id = 1286812, name = 'Path of Venomous Evolution', unobtainable = false},
    {id = 1286807, name = 'Path of Nalorakk', unobtainable = false},
    {id = 1286801, name = 'Path of the Blooming Verdure', unobtainable = false},
    {id = 1286804, name = 'Path of the Brutal Combatant', unobtainable = false},
    {id = 1286809, name = 'Path of the Devious Smuggler', unobtainable = false},
}

FastMythPort[L["Shadowlands Raids"]] = {
    {id = 373190, name = 'Path of the Sire', unobtainable = false},
    {id = 373191, name = 'Path of the Tormented Soul', unobtainable = false},
    {id = 373192, name = 'Path of the First Ones', unobtainable = false}
}

FastMythPort[L["Dragonflight Raids"]] = {
    {id = 432254, name = 'Path of the Primal Prison', unobtainable = false},
    {id = 432258, name = 'Path of the Scorching Dream', unobtainable = false},
    {id = 432257, name = 'Path of the Bitter Legacy', unobtainable = false}
}

FastMythPort[L["War Within Raids"]] = {
    {id = 1226482, name = 'Path of the Liberation of Undermine', unobtainable = false}, -- Liberation of Undermine
    {id = 1239155, name = 'Path of the All-Devouring', unobtainable = false} -- Manaforge Omega
}

