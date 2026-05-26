local utils = require("utils")
local fields = require("fields")
local config = require("config")

utils.EnsureDataDirectoryExists()

config.Log(string.format("[BetterGameplay] Mod root: %s\n", config.getModRoot()))

local patchLoopDone = false

local function InitializeDataTables()
	if patchLoopDone then
		return true
	end
	config.Log("[BetterGameplay] Scanning patch folders and applying JSON...\n")
	local ok = utils.ApplyAllDiscoveredPatches(fields.GetPatchOptions)
	if ok then
		utils.SyncDataJsonFilesBaseline()
		patchLoopDone = true
	end
	return ok
end

LoopAsync(1000, function()
	return InitializeDataTables()
end)

if config.hotreload then
	LoopAsync(1000, function()
		utils.ApplyChangedDiscoveredPatches(fields.GetPatchOptions)
	end)
end
