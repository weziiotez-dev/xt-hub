if not game:IsLoaded() then
    game.Loaded:Wait()
end

local games = {
    [3183403065] = "https://api.luarmor.net/files/v4/loaders/89fe29c39989b1dc87ec35c15b7a3dff.lua", -- Anime Adventures
    [5361032378] = "https://api.luarmor.net/files/v4/loaders/868dfff5946732c54bd61960e8aa0fd5.lua", -- Sol's RNG
    [7660436108] = "https://api.luarmor.net/files/v4/loaders/b9fce3e1ca7c0bc3237b49089e2ef6da.lua", -- Anime Crusaders X
    [10778033190] = "https://api.luarmor.net/files/v4/loaders/c68c47ca50e7cf205a36cd1fc7dabb35.lua", -- Anime Champions X
    [10774764208] = "https://api.luarmor.net/files/v4/loaders/dadbb0d0c57bd37a2e8e78e891ecc843.lua", -- Anime Pixel Legends
}

local env = getgenv()
if type(env.XT_Run) == "table" and env.XT_Run.game == game then
    return
end
env.XT_Run = { game = game }

if games[game.GameId] then
    task.wait(math.random())
    loadstring(game:HttpGet(games[game.GameId]))()
end
