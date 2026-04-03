-- ID, Id_*, and *FileName are handled in utils.MergeTable (jsonKeyUsesFName); list only other FName columns here.
local NoExtraFNames = {}
local FNameFields = {
	Attack = {
		"CharacterAnimation",
		"WeaponAnimation",
	},
	Damage = NoExtraFNames,
	AttackSet = NoExtraFNames,
	Action = {
		"*",
	},
	Character = NoExtraFNames,
	CharacterSelect = NoExtraFNames,
	CharacterImage = NoExtraFNames,
	CharacterCustomVoice = {
		"Category",
		"IndexType",
	},
	CharacterSound = NoExtraFNames,
	ChatText = NoExtraFNames,
	CharacterUniqueImage = NoExtraFNames,
	CharacterVariation = NoExtraFNames,
	CommandList = NoExtraFNames,
	Item = {
		"VariableId"
	},
	ItemText = NoExtraFNames,
	StampText = NoExtraFNames,
	VoiceGroup = NoExtraFNames,
}

local TableInjectionConfig = {
	{ 
		name = "Attack", 
		index = 1, 
		fNameFields = FNameFields.Attack, 
		AddRows = true 
	},
	{ 
		name = "Attack", 
		index = 2,
		fNameFields = FNameFields.Attack,
		AddRows = true 
	},
	{ 
        name = "Attack", 
        index = 3,
		fNameFields = FNameFields.Attack,
		AddRows = true 
	},
	{ 
        name = "Attack", 
        index = 4,
		fNameFields = FNameFields.Attack,
		AddRows = true 
	},
	{ 
        name = "Attack", 
        index = 5,
		fNameFields = FNameFields.Attack,
		AddRows = true 
	},
	{ 
		name = "Damage", 
		index = 1, 
		fNameFields = FNameFields.Damage,
	},
	{ 
        name = "Damage", 
        index = 2,
		fNameFields = FNameFields.Damage,
	},
	{ 
        name = "Damage", 
        index = 3,
		fNameFields = FNameFields.Damage,
	},
	{ 
        name = "Damage", 
        index = 4,
		fNameFields = FNameFields.Damage,
	},
	{ 
        name = "Damage", 
        index = 5,
		fNameFields = FNameFields.Damage,
	},
	{ 
        name = "AttackSet", 
        index = nil, fNameFields = FNameFields.AttackSet, 
        AddRows = true 
    },
	{ 
        name = "Action", 
        index = nil, 
        fNameFields = FNameFields.Action 
    },
	{ name = "ActionBreakFall", index = nil },
	{ name = "ActionDash", index = 1 },
	{ name = "ActionDash", index = 2 },
	{ name = "ActionDash", index = 3 },
	{ name = "ActionDash", index = 4 },
	{ name = "ActionDash", index = 5 },
	{ name = "ActionJump", index = 1 },
	{ name = "ActionJump", index = 2 },
	{ name = "ActionJump", index = 3 },
	{ name = "ActionJump", index = 4 },
	{ name = "ActionJump", index = 5 },
	{ name = "ActionHoming", index = 1 },
	{ name = "ActionHoming", index = 2 },
	{ name = "ActionHoming", index = 3 },
	{ name = "ActionHoming", index = 4 },
	--{ name = "ActionHoming", index = 5 },
	{ name = "ActionMove", index = nil },
	{ name = "ActionStep", index = nil },
	{ name = "Camera", index = nil },
	{ 
		name = "Character", 
		index = nil, 
		fNameFields = FNameFields.Character, 
		AddRows = true 
	},
	{ name = "CharacterBaseParameter", index = nil },
	{ name = "CharacterCursedEnergy", index = nil },
	{ 
		name = "CharacterSelect", 
		index = nil, 
		fNameFields = FNameFields.CharacterSelect, 
		AddRows = true 
	},
	{
		name = "CharacterCustomVoice",
		index = nil,
		fNameFields = FNameFields.CharacterCustomVoice,
		AddRows = true
	},
	{ 
		name = "CharacterImage", 
		index = nil, 
		fNameFields = FNameFields.CharacterImage, 
		AddRows = true 
	},
	{
		name = "CharacterUniqueImage",
		index = nil,
		fNameFields = FNameFields.CharacterUniqueImage,
		AddRows = true
	},
	{
		name = "CharacterVariation",
		index = nil,
		fNameFields = FNameFields.CharacterVariation,
		AddRows = true
	},
	{ name = "Global", index = nil },
	{ name = "GlobalCorrect", index = nil },
	{
		name = "CommandList",
		index = nil,
		fNameFields = FNameFields.CommandList,
		AddRows = true
	},
	{
		name = "CharacterSound",
		index = nil,
		fNameFields = FNameFields.CharacterSound,
		AddRows = true
	},
	{ 
		name = "ChatText", 
		index = "_En", 
		fNameFields = FNameFields.ChatText, 
		AddRows = true 
	},
	{
		name = "Item",
		index = nil,
		fNameFields = FNameFields.Item,
		AddRows = true
	},
	{
		name = "ItemText",
		index = "_En",
		fNameFields = FNameFields.ItemText,
		AddRows = true
	},
	{
		name = "StampText",
		index = "_En",
		fNameFields = FNameFields.StampText,
		AddRows = true
	},
	{
		name = "VoiceGroup",
		index = nil,
		fNameFields = FNameFields.VoiceGroup,
		AddRows = true
	},
}

--- Lookup FNameFields / AddRows for a logical table (must match TableInjectionConfig entries).
local function GetPatchOptions(tableName, tableIndex)
	for _, entry in ipairs(TableInjectionConfig) do
		if entry.name == tableName and entry.index == tableIndex then
			return entry.fNameFields, entry.AddRows
		end
	end
	return nil, nil
end

return {
	TableInjectionConfig = TableInjectionConfig,
	GetPatchOptions = GetPatchOptions,
}
