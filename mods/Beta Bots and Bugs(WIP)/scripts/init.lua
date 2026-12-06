local description = "Adds Beta versions of all Vek in Bots and Bugs. See mod options.(WIP)"

local mod = {
	id = "Meta_BetaBotsAndBugs",
	name = "Beta Bots and Bugs(WIP)",
	version = "1.0.0",
	requirements = {},
	dependencies = { 
		modApiExt = "1.21",
		memedit = "1.1.4",
		easyEdit = "2.0.6",
		lmn_bots_and_bugs = "2.4.0",
		Meta_BetaVek = "1.0.0",
	},
	modApiVersion = "2.9.2",
	icon = "mod_icon.png",
	description = description,
	--metadata = metadata,
}


function mod:init()
	require(self.scriptPath.."botsAndBugsPawns")
	require(self.scriptPath.."botsAndBugsWeapons")
	require(self.scriptPath.."doubleSpawn")
end

function mod:load(options, version)
	require(self.scriptPath .. "doubleSpawn"):load()
end

function mod:metadata()
	modApi:addGenerationOption(
		"Betalmn_Wyrm",
		"Beta Wyrm spawn settings",
		"Pick the percentage of Wyrms that will be replaced by Transfigured or Beta Wyrms. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"Betalmn_Crusher",
		"Beta Crusher spawn settings",
		"Pick the percentage of Crushers that will be replaced by Transfigured or Beta Crushers. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"Betalmn_Floater",
		"Beta Floater spawn settings",
		"Pick the percentage of Floaters that will be replaced by Transfigured or Beta Floaters. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"Betalmn_Roach",
		"Beta Roach spawn settings",
		"Pick the percentage of Roachs that will be replaced by Transfigured or Beta Roachs. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"Betalmn_Spitter",
		"Beta Spitter spawn settings",
		"Pick the percentage of Spitters that will be replaced Transfigured or by Beta Spitters. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"Betalmn_Swarmer",
		"Beta Swarmer spawn settings",
		"Pick the percentage of Swarmers that will be replaced Transfigured or by Beta Swarmers. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"Betalmn_Wyrm",
		"Beta Wyrm spawn settings",
		"Pick the percentage of Wyrms that will be replaced by Transfigured or Beta Wyrms. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
end

return mod