--[[
    Passolini HUB -- point d'entree unique
    Genere automatiquement par VoidPusher, ne pas editer a la main.
    Build: 2026-12-16 12:42:57
]]

local UI_URL  = "https://raw.githubusercontent.com/csgo1compte-cloud/RayVoidUi/refs/heads/main/RayVoid"
local DISCORD = "https://discord.gg/Sxar4zKdt"
local API     = ""

local MAP = {
	["7633926880"] = {{n="BloxStrike",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/BloxStrike"}},
	["10435409529"] = {{n="My-Cookie-Factory",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/My-Cookie-Factory"}},
	["10563114921"] = {{n="Steal-An-Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Steal-An-Egg"}},
	["10629695169"] = {{n="teste",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/teste"}},
	["10701622575"] = {{n="Steal-an-Anime-Pack",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Steal-an-Anime-Pack"}},
	["10708913337"] = {{n="Anime-Dice",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Anime-Dice"}},
	["10740316645"] = {{n="My-Anime-Mine",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/My-Anime-Mine"}},
	["10759534802"] = {{n="Roll-Army-to-Fight!",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Roll-Army-to-Fight!"}},
	["10765288803"] = {{n="Break-and-Steal-an-Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Break-and-Steal-an-Egg"}},
	["10766468833"] = {{n="Cut-a-Rock",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Cut-a-Rock"}},
	["10766620257"] = {{n="Bike-For-Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Bike-For-Egg"}},
	["10766972131"] = {{n="Throw-Food-For-Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Throw-Food-For-Animals"}},
	["10767621216"] = {{n="Jump-for-Cases",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Jump-for-Cases"}},
	["10769315427"] = {{n="Steal-A-Pet-And-Ride-It",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Steal-A-Pet-And-Ride-It"}},
	["10769384180"] = {{n="Fake-an-Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Fake-an-Egg"}},
	["10769563057"] = {{n="Steal-a-PC",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Steal-a-PC"}},
	["10770026560"] = {{n="Cast-a-Magnet",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Cast-a-Magnet"}},
	["10770028830"] = {{n="Roll-for-Cars",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Roll-for-Cars"}},
	["10771053183"] = {{n="Net-a-Fish",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Net-a-Fish"}},
	["10773971368"] = {{n="129516203408961",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/129516203408961"}},
	["10774071683"] = {{n="Fish-For-Sea-Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Fish-For-Sea-Animals"}},
	["10774303559"] = {{n="Fish-for-Secret-Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Fish-for-Secret-Animals"}},
	["10774497765"] = {{n="Throw-Your-Friend-to-Monsters",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Throw-Your-Friend-to-Monsters"}},
	["10774500456"] = {{n="Pull-a-Dino",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Pull-a-Dino"}},
	["10774649708"] = {{n="Chop-a-Tree-and-Grow-an-Egg",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Chop-a-Tree-and-Grow-an-Egg"}},
	["10774764208"] = {{n="Anime-Pixel-Legends",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Anime-Pixel-Legends"}},
	["10774784939"] = {{n="Shoot-Arrows-For-Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Shoot-Arrows-For-Animals"}},
	["10775233577"] = {{n="Grow-Wings!",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Grow-Wings!"}},
	["10775691788"] = {{n="Throw-An-Egg-Into-Space",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Throw-An-Egg-Into-Space"}},
	["10775965400"] = {{n="Wake-Up-An-Animal",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Wake-Up-An-Animal"}},
	["10776692342"] = {{n="Snipe-For-Animals",u="https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/main/Snipe-For-Animals"}},
}

-- ---------------------------------------------------------------------------

-- On route sur GameId (l'univers), pas sur PlaceId : il est identique dans
-- le lobby et toutes les places d'un meme jeu.
local gameId  = tostring(game.GameId)
local entries = MAP[gameId]

-- Beacon de lancement : envoye pour CHAQUE execution du hub, supporte ou
-- non, AVANT toute decision de routage. C'est ce qui alimente le funnel
-- "lancements -> sessions reelles" et revele les jeux demandes mais pas
-- encore couverts. Fire-and-forget dans un task.spawn : ne bloque jamais
-- le chargement du script, et un echec reseau est sans consequence.
task.spawn(function()
    if API == "" then return end
    local fn = nil
    if syn and syn.request then fn = syn.request
    elseif http and http.request then fn = http.request
    elseif http_request then fn = http_request
    elseif request then fn = request end
    if not fn then return end

    local player = game:GetService("Players").LocalPlayer
    if not player then return end

    local gameName = "Unknown"
    pcall(function()
        gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
    end)

    local execName = "Unknown"
    pcall(function() execName = identifyexecutor() or "Unknown" end)

    local body = game:GetService("HttpService"):JSONEncode({
        user_id   = tostring(player.UserId),
        username  = player.Name,
        place_id  = tostring(game.PlaceId),
        game_id   = gameId,
        game_name = gameName,
        executor  = execName,
    })

    pcall(fn, {
        Url = API .. "/loader/launch",
        Method = "POST",
        Headers = { ["Content-Type"] = "application/json" },
        Body = body,
    })
end)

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

-- Jeu non supporte : rien a afficher, l'UI n'est meme pas chargee.
if not entries then
    if not runScript("https://raw.githubusercontent.com/BadjoClan/Passolini-DIST/refs/heads/main/Universal.lua") then
        warn("[Passolini HUB] no script for this game")
    end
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
-- ShowCredit() seulement ici : c'est le seul cas ou l'UI sert vraiment a
-- lancer un script. Pas de credit affiche sur un ecran d'erreur qui ne
-- charge rien.
if entries and #entries > 1 then
    Ui:ShowCredit()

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
