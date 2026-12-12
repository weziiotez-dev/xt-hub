if not game:IsLoaded() then
    game.Loaded:Wait()
end

local games = {
    [3183403065] = "https://api.luarmor.net/files/v4/loaders/52941c8f0838d7f74923e16b8fd94121.lua", -- Anime Adventures
    [5361032378] = "https://api.luarmor.net/files/v4/loaders/ad7634841136bb70eff27f685da89e02.lua", -- Sol's RNG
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
else
    loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/897964ec223bd1b03b5ee7c6e04dc6d8.lua"))()
end
