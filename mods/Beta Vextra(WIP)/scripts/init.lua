local description = "Adds Beta versions of all Vek in Vextra. See mod options.(WIP)"

local mod = {
	id = "HK_BetaVextra",
	name = "Beta Vextra(WIP)",
	version = "WIP",
	requirements = {},
	dependencies = { 
		modApiExt = "1.21",
		memedit = "1.1.4",
		easyEdit = "2.0.6",
		Djinn_NAH_Tatu_Vextra = "1.1.0",
		HK_BetaVek = "1.0.0",
	},
	modApiVersion = "2.9.2",
	icon = "mod_icon.png",
	description = description,
}


function mod:init()
	require(self.scriptPath.."pawns")
	require(self.scriptPath.."anthill")
	require(self.scriptPath.."antlion")
	require(self.scriptPath.."cockroach")
	require(self.scriptPath.."dragonfly")
	require(self.scriptPath.."fly")
	require(self.scriptPath.."icecrawler")
	require(self.scriptPath.."mantis")
	require(self.scriptPath.."pillbug")
	require(self.scriptPath.."silkworm")
	require(self.scriptPath.."stinkbug")
	require(self.scriptPath.."termites")
	require(self.scriptPath.."thunderbug")
end

function mod:load(options, version)
end

function mod:metadata()
	modApi:addGenerationOption(
		"BetaDNT_Anthill",
		"Beta Anthill spawn settings",
		"Pick the percentage of Anthills that will be replaced by Transfigured or Beta Anthills. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Antlion",
		"Beta Antlion spawn settings",
		"Pick the percentage of Antlions that will be replaced by Transfigured or Beta Antlions. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Cockroach",
		"Beta Cockroach spawn settings",
		"Pick the percentage of Cockroaches that will be replaced by Transfigured or Beta Cockroaches. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Dragonfly",
		"Beta Dragonfly spawn settings",
		"Pick the percentage of Dragonflies that will be replaced by Transfigured or Beta Dragonflies. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Fly",
		"Beta Fly spawn settings",
		"Pick the percentage of Flies that will be replaced by Transfigured or Beta Flies. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_IceCrawler",
		"Beta Ice Crawler spawn settings",
		"Pick the percentage of Ice Crawlers that will be replaced by Transfigured or Beta Ice Crawlers. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Mantis",
		"Beta Mantis spawn settings",
		"Pick the percentage of Mantis that will be replaced by Transfigured or Beta Mantis. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Pillbug",
		"Beta Pillbug spawn settings",
		"Pick the percentage of Pillbugs that will be replaced by Transfigured or Beta Pillbugs. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Silkworm",
		"Beta Silkworm spawn settings",
		"Pick the percentage of Silkworms that will be replaced by Transfigured or Beta Silkworms. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Stinkbug",
		"Beta Stinkbug spawn settings",
		"Pick the percentage of Stinkbugs that will be replaced by Transfigured or Beta Stinkbugs. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Termites",
		"Beta Termites spawn settings",
		"Pick the percentage of Termites that will be replaced by Transfigured or Beta Termites. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
	modApi:addGenerationOption(
		"BetaDNT_Thunderbug",
		"Beta Thunderbug spawn settings",
		"Pick the percentage of Thunderbugs that will be replaced by Transfigured or Beta Thunderbugs. Can default to the overall percentage defined above.",
		{ strings = { "Default", "0%", "10%", "20%", "30%", "40%", "50%", "60%", "70%", "80%", "90%", "100%" }, 
		  values = { "Default", 0,0.1,0.2,0.3,0.4,0.5,0.6,0.7,0.8,0.9,1 } }
	)
end

return mod