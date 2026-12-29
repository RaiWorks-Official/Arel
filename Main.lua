local PlaceId = game.PlaceId
local Repo = "https://raw.githubusercontent.com/RaiWorks-Official/Arel/main/Games/"

local Supported = {
    ["Snipe For Animals"] = {
        Id = 134649509355224,
        File = "SFA.luau",
    },
}

local PlaceFile = nil

for _, config in pairs(Supported) do
    if config.Id == PlaceId then
        PlaceFile = config.File
        break
    end
end

if PlaceFile then
    loadstring(game:HttpGet(Repo .. PlaceFile))()
else
    error("Game Not Supported! Place ID: " .. tostring(PlaceId))
end
