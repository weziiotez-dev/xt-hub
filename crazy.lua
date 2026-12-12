if not game:IsLoaded() then
    game.Loaded:Wait()
end

local games = {
    [3183403065] = "https://api.luarmor.net/files/v4/loaders/52941c8f0838d7f74923e16b8fd94121.lua", -- Anime Adventures
    [5361032378] = "https://api.luarmor.net/files/v4/loaders/ad7634841136bb70eff27f685da89e02.lua", -- Sol's RNG
    [7660436108] = "https://api.luarmor.net/files/v4/loaders/b9fce3e1ca7c0bc3237b49089e2ef6da.lua", -- Anime Crusaders X
    [10778033190] = "https://api.luarmor.net/files/v4/loaders/c68c47ca50e7cf205a36cd1fc7dabb35.lua", -- Anime Champions X
    [10774764208] = "https://api.luarmor.net/files/v4/loaders/dadbb0d0c57bd37a2e8e78e891ecc843.lua", -- Anime Pixel Legends
}

local env = getgenv()
local run, loader = env.XT_Run, env.__XTLDR
if type(run) == "table" and run.game == game then
    local up = type(loader) == "table" and loader.game == game and loader.up
    if up and up() or not up and os.clock() - run.at < 30 then
        return
    end
end
env.XT_Run = { game = game, at = os.clock() }

if games[game.GameId] then
    task.wait(math.random())
    loadstring(game:HttpGet(games[game.GameId]))()
end
