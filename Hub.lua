--[[
    Passolini HUB -- point d'entree unique
    Genere automatiquement par dev.akkiwi.com, ne pas editer a la main.
    Build: 2026-12-29 09:16:10
]]

local UI_URL    = "https://raw.githubusercontent.com/csgo1compte-cloud/RayVoidUi/refs/heads/main/RayVoid"
local DISCORD   = "https://discord.gg/Sxar4zKdt"
local UNIVERSAL = "https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Universal.lua"

local MAP = {
	["7633926880"] = {{n="BloxStrike",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/BloxStrike"}},
	["10435409529"] = {{n="My Cookie Factory",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/My-Cookie-Factory"}},
	["10629695169"] = {{n="teste",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/teste"}},
	["10701622575"] = {{n="Steal an Anime Pack",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Steal-an-Anime-Pack"}},
	["10708913337"] = {{n="Anime Dice",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Anime-Dice"}},
	["10740316645"] = {{n="My Anime Mine",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/My-Anime-Mine"}},
	["10759534802"] = {{n="Roll Army to Fight!",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Roll-Army-to-Fight!"}},
	["10765288803"] = {{n="Break and Steal an Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Break-and-Steal-an-Egg"}},
	["10766468833"] = {{n="Cut a Rock",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Cut-a-Rock"}},
	["10766620257"] = {{n="Bike For Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Bike-For-Egg"}},
	["10766972131"] = {{n="Throw Food For Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Throw-Food-For-Animals"}},
	["10767621216"] = {{n="Jump for Cases",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Jump-for-Cases"}},
	["10769315427"] = {{n="Steal A Pet And Ride It",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Steal-A-Pet-And-Ride-It"}},
	["10769384180"] = {{n="Fake an Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Fake-an-Egg"}},
	["10769563057"] = {{n="Steal a PC",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Steal-a-PC"}},
	["10770026560"] = {{n="Cast a Magnet",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Cast-a-Magnet"}},
	["10770028830"] = {{n="Roll for Cars",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Roll-for-Cars"}},
	["10771053183"] = {{n="Net a Fish",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Net-a-Fish"}},
	["10773971368"] = {{n="Barber Empire",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/129516203408961"}},
	["10774071683"] = {{n="Fish For Sea Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Fish-For-Sea-Animals"}},
	["10774303559"] = {{n="Fish for Secret Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Fish-for-Secret-Animals"}},
	["10774500456"] = {{n="Pull a Dino",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Pull-a-Dino"}},
	["10774649708"] = {{n="Chop a Tree and Grow an Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Chop-a-Tree-and-Grow-an-Egg"}},
	["10774764208"] = {{n="Anime Pixel Legends",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Anime-Pixel-Legends"}},
	["10774784939"] = {{n="Shoot Arrows For Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Shoot-Arrows-For-Animals"}},
	["10775233577"] = {{n="Grow Wings!",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Grow-Wings!"}},
	["10775691788"] = {{n="Throw An Egg Into Space",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Throw-An-Egg-Into-Space"}},
	["10775965400"] = {{n="Wake Up An Animal",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Wake-Up-An-Animal"}},
	["10776692342"] = {{n="Snipe For Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Snipe-For-Animals"}},
	["10777448171"] = {{n="Throw Magnet For Treasure",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Throw-Magnet-For-Treasure"}},
	["10781798986"] = {{n="Knife For Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Knife-For-Animals"}},
}

-- ---------------------------------------------------------------------------

-- On route sur GameId (l'univers), pas sur PlaceId : il est identique dans
-- le lobby et toutes les places d'un meme jeu.
local gameId  = tostring(game.GameId)
local entries = MAP[gameId]

local function copyText(text)
    if setclipboard then
        pcall(setclipboard, text)
    end
end

local function runScript(url)
    local ok, src = pcall(function()
        return game:HttpGet(url)
    end)
    if not ok or type(src) ~= "string" or #src < 16 then
        warn("[Passolini HUB] download failed: " .. tostring(url))
        return false
    end
    local fn, err = loadstring(src)
    if not fn then
        warn("[Passolini HUB] compile failed: " .. tostring(err))
        return false
    end
    local ranOk, runErr = pcall(fn)
    if not ranOk then
        warn("[Passolini HUB] runtime error: " .. tostring(runErr))
        return false
    end
    return true
end

-- Chemin rapide : un seul script pour ce jeu, on charge sans passer par l'UI.
if entries and #entries == 1 then
    runScript(entries[1].u)
    return
end

-- Aucun script pour ce jeu : le script universel s'il y en a un, sinon juste un warn et le Discord copie.
if not entries then
    if UNIVERSAL ~= "" and runScript(UNIVERSAL) then return end
    copyText(DISCORD)
    warn("[Passolini HUB] No script for this game. Join the Discord (invite copied to your clipboard): " .. DISCORD)
    return
end

-- A partir d'ici on a besoin de l'interface (selection de script).
local okUi, Ui = pcall(function()
    return loadstring(game:HttpGet(UI_URL))()
end)
if not okUi or not Ui then
    warn("[Passolini HUB] UI failed to load")
    return
end

Ui:SetScriptName("Passolini HUB")

-- [ Plusieurs scripts pour ce jeu : selection ]
if entries and #entries > 1 then
    Ui:MainCredit()

    local Window = Ui:CreateWindow({
        Name = "Passolini HUB",
        LoadingTitle = "Passolini HUB",
        LoadingSubtitle = "by Passolini",
        ConfigurationSaving = { Enabled = true, FolderName = "PassoliniHub", FileName = "hub" },
    })

    local Tab = Window:CreateTab("Scripts", "gamepad-2")

    Tab:CreateParagraph({
        Title = "Multiple scripts available",
        Content = tostring(#entries) .. " scripts exist for this game. Pick the one you want to load.",
    })

    for i = 1, #entries do
        local entry = entries[i]
        Tab:CreateButton({
            Name = "Load " .. entry.n,
            Callback = function()
                pcall(function() Ui:Destroy() end)
                task.wait(0.25)
                runScript(entry.u)
            end,
        })
    end

    return
end
