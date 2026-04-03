local utils = require("utils")
local fields = require("fields")
local config = require("config")

utils.EnsureDataDirectoryExists()

-- ================= CONFIGURATION =================
local PHYSICS_SPEED   = 1.0
local ANIMATION_SPEED = 1.0
local ENEMY_PHYSICS_SPEED = 1.2
local ENEMY_ANIMATION_SPEED = 1.2
-- =================================================
																				
NotifyOnNewObject("/Script/LevelSequence.LevelSequencePlayer", function(Player)
    -- We wait until the object is actually 'in the world' to avoid the context error
    -- Checking if it has a 'PlaybackSettings' property is a good safety check
    ExecuteWithDelay(100, function()
        if Player:IsValid() then
            -- Try setting the PlayRate property directly
            -- Many UE5 games store this in a struct called PlaybackSettings
            local Settings = Player:GetPropertyValue("PlaybackSettings")
            if Settings then
                Settings.PlayRate = ANIMATION_SPEED
                config.debugPrint("[Mod] Set PlayRate via Settings")
            end
        end
    end)
end)

function SetActorPhysicsAndAnimationSpeed(Actor, Physics_Speed, Animation_Speed)
	-- Internal Clock
	Actor.CustomTimeDilation = PHYSICS_SPEED
		
	-- Animation Speed
	if Actor.Mesh and Actor.Mesh:IsValid() then
		pcall(function() 
			Actor.Mesh.GlobalAnimRateScale = ANIMATION_SPEED 
		end)
	end	
end

-- Register the hook to catch every actor as it initializes
function ApplyPlayerSpeedIncrease(ActorParam)
    -- FIX: Use :get() to retrieve the actual Actor from the RemoteUnrealParam
    local Actor = ActorParam:get()
    
    -- 1. Early exit if the actor isn't valid
    if not Actor:IsValid() then return end

    local name = Actor:GetFullName()
	
	-- If effect, return
	if name:find("FX_") then return end

    -- 2. Filter for your specific fighters (CN_ or CP_)
	if name:find("CP_") then
		SetActorPhysicsAndAnimationSpeed(Actor, PHYSICS_SPEED, ANIMATION_SPEED)
	elseif name:find("CN_") then
		SetActorPhysicsAndAnimationSpeed(Actor, ENEMY_PHYSICS_SPEED, ENEMY_ANIMATION_SPEED)
	end
end


RegisterBeginPlayPostHook(ApplyPlayerSpeedIncrease)

config.debugPrint("[BetterGameplay] Animation speed set to: " .. ANIMATION_SPEED .. "\n")
config.debugPrint("[BetterGameplay] Physics speed set to: " .. PHYSICS_SPEED .. "\n")


local function InitializeDataTables()
	config.debugPrint("[BetterGameplay] Scanning Content/DataTables (subfolders) and applying patches \n")
	return utils.ApplyAllDiscoveredPatches(fields.GetPatchOptions)
end


LoopAsync(1000, function()
	return InitializeDataTables()
end)

if config.hotreload then
	LoopAsync(1000, function()
		if utils.HaveDataJsonFilesChanged() then
			if InitializeDataTables() then
				utils.SyncDataJsonFilesBaseline()
			end
		end
	end)
end