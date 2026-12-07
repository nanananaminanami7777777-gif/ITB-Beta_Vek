local mod = mod_loader.mods[modApi.currentMod]
local resourcePath = mod.resourcePath
local scriptPath = mod.scriptPath

local writepath = "img/units/aliens/"
local readpath = resourcePath .. writepath
local imagepath = writepath:sub(5,-1)
local a = ANIMS
local trait = require(mod.scriptPath..'libs/trait')

local function IsTipImage()
	return Board:GetSize() == Point(6,6)
end

TIER_Beta = 20

-------------
--  Trait  --
-------------

trait:add({
    pawnType = "BetaStarfish1",
    icon = resourcePath.."img/combat/traits/sweat.png",
    desc_title = "Timid",
    desc_text = "This vek will flee away if somthing adjacent being damaged."
})

trait:add({
    pawnType = "BetaStarfish2",
    icon = resourcePath.."img/combat/traits/sweat.png",
    desc_title = "Timid",
    desc_text = "This vek will flee away if somthing adjacent being damaged."
})

-------------
--   Art   --
-------------


local names = {"blobber", "spider", "beetle", "starfish", "crab", "burnbug", "firefly", "leaper", "scarab", "mosquito", "digger", "centipede", "bouncer", "moth", "dungbeetle", "hornet", "burrower", "scorpion", "shaman", "totem"} --list all

for i = 1, #names do
	local name = names[i]
	modApi:appendAsset(writepath.."Beta"..name..".png", readpath.."Beta"..name..".png")
	modApi:appendAsset(writepath.."Beta"..name.."a.png", readpath.."Beta"..name.."a.png")
	modApi:appendAsset(writepath.."Beta"..name.."_death.png", readpath.."Beta"..name.."_death.png")
	modApi:appendAsset(writepath.."Beta"..name.."_emerge.png", readpath.."Beta"..name.."_emerge.png")
	a["Beta"..name] = a[name]:new{ Image = "units/aliens/Beta"..name..".png"}
	a["Beta"..name.."e"] = a[name.."e"]:new{ Image = "units/aliens/Beta"..name.."_emerge.png"}
	a["Beta"..name.."d"] = a[name.."d"]:new{ Image = "units/aliens/Beta"..name.."_death.png"}
	a["Beta"..name.."a"] = a[name.."a"]:new{ Image = "units/aliens/Beta"..name.."a.png"}
end
modApi:appendAsset(writepath.."Betablob.png", readpath.."Betablob.png")
modApi:appendAsset(writepath.."Betablob_death.png", readpath.."Betablob_death.png")
a["Betalob"] = a["blob"]:new{ Height = 1, Image = "units/aliens/Betablob.png"}
a["Betablobd"] = a["blobd"]:new{ Height = 1, Image = "units/aliens/Betablob_death.png"}


modApi:appendAsset("img/portraits/enemy/BetaBeetle2.png", resourcePath.."img/portraits/enemy/BetaBeetle2.png")
modApi:appendAsset("img/portraits/enemy/BetaBlobber2.png", resourcePath.."img/portraits/enemy/BetaBlobber2.png")
modApi:appendAsset("img/portraits/enemy/BetaBouncer2.png", resourcePath.."img/portraits/enemy/BetaBouncer2.png")
modApi:appendAsset("img/portraits/enemy/BetaBurnbug2.png", resourcePath.."img/portraits/enemy/BetaBurnbug2.png")
modApi:appendAsset("img/portraits/enemy/BetaBurrower2.png", resourcePath.."img/portraits/enemy/BetaBurrower2.png")
modApi:appendAsset("img/portraits/enemy/BetaCentipede2.png", resourcePath.."img/portraits/enemy/BetaCentipede2.png")
modApi:appendAsset("img/portraits/enemy/BetaCrab2.png", resourcePath.."img/portraits/enemy/BetaCrab2.png")
modApi:appendAsset("img/portraits/enemy/BetaDigger2.png", resourcePath.."img/portraits/enemy/BetaDigger2.png")
modApi:appendAsset("img/portraits/enemy/BetaDung2.png", resourcePath.."img/portraits/enemy/BetaDung2.png")
modApi:appendAsset("img/portraits/enemy/BetaFirefly2.png", resourcePath.."img/portraits/enemy/BetaFirefly2.png")
modApi:appendAsset("img/portraits/enemy/BetaHornet2.png", resourcePath.."img/portraits/enemy/BetaHornet2.png")
modApi:appendAsset("img/portraits/enemy/BetaLeaper2.png", resourcePath.."img/portraits/enemy/BetaLeaper2.png")
modApi:appendAsset("img/portraits/enemy/BetaMosquito2.png", resourcePath.."img/portraits/enemy/BetaMosquito2.png")
modApi:appendAsset("img/portraits/enemy/BetaMoth2.png", resourcePath.."img/portraits/enemy/BetaMoth2.png")
modApi:appendAsset("img/portraits/enemy/BetaScarab2.png", resourcePath.."img/portraits/enemy/BetaScarab2.png")
modApi:appendAsset("img/portraits/enemy/BetaScorpion2.png", resourcePath.."img/portraits/enemy/BetaScorpion2.png")
modApi:appendAsset("img/portraits/enemy/BetaShaman2.png", resourcePath.."img/portraits/enemy/BetaShaman2.png")
modApi:appendAsset("img/portraits/enemy/BetaSpider2.png", resourcePath.."img/portraits/enemy/BetaSpider2.png")
modApi:appendAsset("img/portraits/enemy/Betaspiderling1.png", resourcePath.."img/portraits/enemy/Betaspiderling1.png")
modApi:appendAsset("img/portraits/enemy/BetaStarfish2.png", resourcePath.."img/portraits/enemy/BetaStarfish2.png")
modApi:appendAsset("img/portraits/enemy/BetaTotem2.png", resourcePath.."img/portraits/enemy/BetaTotem2.png")

---------------
--   Pawns   --
---------------

--edit:
--Name
--ImageOffset
--SkillList
--DONT CHANGE Portrait
--AddPawn

BetaBurnbug1 = Pawn:new{
	Name = "Gastropod of Devour",
	Health = 3,
	MoveSpeed = 3,
	Image = "Betaburnbug",
	ImageOffset = 0,
	Ranged = 1,
	SkillList = { "BetaBurnbugAtk1" },
	SoundLocation = "/enemy/burnbug/",
	Portrait = "enemy/BetaBurnbug2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,	
}
AddPawn("BetaBurnbug1")

BetaBurnbug2 = Pawn:new{
	Name = "Beta Gastropod",
	Health = 5,
	MoveSpeed = 3,
	Image = "Betaburnbug",
	ImageOffset = 1,
	Ranged = 1,
	SkillList = { "BetaBurnbugAtk2" },
	SoundLocation = "/enemy/burnbug/",
	Portrait = "enemy/BetaBurnbug2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaBurnbug2")

BetaFirefly1 = Pawn:new{
	Name = "Firefly of Volatility",
	Health = 3,
	MoveSpeed = 2,
	Image = "Betafirefly",
	ImageOffset = 0,
	Ranged = 1,
	SkillList = { "BetaFireflyAtk1" },
	SoundLocation = "/enemy/firefly/",
	Portrait = "enemy/BetaFirefly2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,	
}
AddPawn("BetaFirefly1")

BetaFirefly2 = Pawn:new{
	Name = "Beta Firefly",
	Health = 5,
	MoveSpeed = 2,
	Image = "Betafirefly",
	ImageOffset = 1,
	Ranged = 1,
	SkillList = { "BetaFireflyAtk2" },
	SoundLocation = "/enemy/firefly/",
	Portrait = "enemy/BetaFirefly2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaFirefly2")

BetaLeaper1 = Pawn:new{
	Name = "Leaper of Spilt",
	Health = 1,
	MoveSpeed = 4,
	Image = "Betaleaper",
	ImageOffset = 0,
	Jumper = true,
	SkillList = { "BetaLeaperAtk1_StarfishAtk" },
	SoundLocation = "/enemy/leaper/",
	Portrait = "enemy/BetaLeaper2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,	
}
AddPawn("BetaLeaper1")

BetaLeaper2 = Pawn:new{
	Name = "Beta Leaper",
	Health = 3,
	MoveSpeed = 4,
	Image = "Betaleaper",
	ImageOffset = 1,
	Jumper = true,
	SkillList = { "BetaLeaperAtk2_StarfishAtk" },
	SoundLocation = "/enemy/leaper/",
	Portrait = "enemy/BetaLeaper2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaLeaper2")

BetaScarab1 = Pawn:new{
	Name = "Scarab of Loose Cannon",
	Health = 2,
	MoveSpeed = 4,
	Image = "Betascarab",
	ImageOffset = 0,
	Ranged = 1,
	SkillList = { "BetaScarabAtk1" },
	SoundLocation = "/enemy/scarab/",
	Portrait = "enemy/BetaScarab2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaScarab1")

BetaScarab2 = Pawn:new{
	Name = "Beta Scarab",
	Health = 4,
	MoveSpeed = 4,
	Image = "Betascarab",
	ImageOffset = 1,
	Ranged = 1,
	SkillList = { "BetaScarabAtk2" },
	SoundLocation = "/enemy/scarab/",
	Portrait = "enemy/BetaScarab2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaScarab2")

BetaMosquito1 = Pawn:new{
	Name = "Mosquito of Heatseeker",
	Health = 2,
	MoveSpeed = 3,
	Image = "Betamosquito",
	ImageOffset = 0,
	SkillList = { "BetaMosquitoAtk1" },
	SoundLocation = "/enemy/mosquito/",
	Portrait = "enemy/BetaMosquito2",
	Flying = true,
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaMosquito1")

BetaMosquito2 = Pawn:new{
	Name = "Beta Mosquito",
	Health = 4,
	MoveSpeed = 3,
	Image = "Betamosquito",
	ImageOffset = 1,
	SkillList = { "BetaMosquitoAtk2" },
	SoundLocation = "/enemy/mosquito/",
	Portrait = "enemy/BetaMosquito2",
	Flying = true,
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaMosquito2")

BetaDigger1 = Pawn:new{
	Name = "Digger of Go",
	Health = 3,
	MoveSpeed = 3,
	Image = "Betadigger",
	ImageOffset = 0,
	SkillList = { "BetaDiggerAtk1" },
	SoundLocation = "/enemy/digger/",
	Portrait = "enemy/BetaDigger2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaDigger1")

BetaDigger2 = Pawn:new{
	Name = "Beta Digger",
	Health = 5,
	MoveSpeed = 3,
	Image = "Betadigger",
	ImageOffset = 1,
	SkillList = { "BetaDiggerAtk2" },
	SoundLocation = "/enemy/digger/",
	Portrait = "enemy/BetaDigger2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaDigger2")

BetaCentipede1 = Pawn:new{
	Name = "Centipede of Airburst",
	Health = 2,
	MoveSpeed = 3,
	Image = "Betacentipede",
	ImageOffset = 0,
	SkillList = { "BetaCentipedeAtk1" },
	SoundLocation = "/enemy/centipede/",
	Portrait = "enemy/BetaCentipede2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaCentipede1")

BetaCentipede2 = Pawn:new{
	Name = "Beta Centipede",
	Health = 4,
	MoveSpeed = 3,
	Image = "Betacentipede",
	ImageOffset = 1,
	SkillList = { "BetaCentipedeAtk2" },
	SoundLocation = "/enemy/centipede/",
	Portrait = "enemy/BetaCentipede2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaCentipede2")

BetaBouncer1 = Pawn:new{
	Name = "Bouncer of V",
	Health = 2,
	MoveSpeed = 3,
	Image = "Betabouncer",
	ImageOffset = 0,
	SkillList = { "BetaBouncerAtk1_StarfishAtk" },
	SoundLocation = "/enemy/bouncer/",
	Portrait = "enemy/BetaBouncer2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaBouncer1")

BetaBouncer2 = Pawn:new{
	Name = "Beta Bouncer",
	Health = 4,
	MoveSpeed = 3,
	Image = "Betabouncer",
	ImageOffset = 1,
	SkillList = { "BetaBouncerAtk2_StarfishAtk" },
	SoundLocation = "/enemy/bouncer/",
	Portrait = "enemy/BetaBouncer2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaBouncer2")

BetaMoth1 = Pawn:new{
	Name = "Moth of Pulse",
	Health = 3,
	MoveSpeed = 3,
	Flying = true,
	Image = "Betamoth",
	ImageOffset = 0,
	Ranged = 1,
	SkillList = { "BetaMothAtk1" },
	SoundLocation = "/enemy/moth/",
	Portrait = "enemy/BetaMoth2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaMoth1")

BetaMoth2 = Pawn:new{
	Name = "Beta Moth",
	Health = 5,
	MoveSpeed = 3,
	Flying = true,
	Image = "Betamoth",
	ImageOffset = 1,
	Ranged = 1,
	SkillList = { "BetaMothAtk2" },
	SoundLocation = "/enemy/moth/",
	Portrait = "enemy/BetaMoth2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaMoth2")

BetaDung1 = Pawn:new{
	Name = "Tumblebug of Overkill",
	Health = 3,
	MoveSpeed = 3,
	Image = "Betadungbeetle",
	ImageOffset = 0,
	SkillList = { "BetaDungAtk1" },
	SoundLocation = "/enemy/dung/",
	Portrait = "enemy/BetaDung2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaDung1")

BetaDung2 = Pawn:new{
	Name = "Beta Tumblebug",
	Health = 5,
	MoveSpeed = 3,
	Image = "Betadungbeetle",
	ImageOffset = 1,
	SkillList = { "BetaDungAtk2" },
	SoundLocation = "/enemy/dung/",
	Portrait = "enemy/BetaDung2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaDung2")

BetaHornet1 = Pawn:new{
	Name = "Hornet of Proliferation",
	Health = 1,
	MoveSpeed = 4,
	Image = "Betahornet",
	ImageOffset = 0,
	SkillList = { "BetaHornetAtk1" },
	SoundLocation = "/enemy/hornet/",
	Portrait = "enemy/BetaHornet2",
	Flying = true,
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaHornet1")

BetaHornet2 = Pawn:new{
	Name = "Beta Hornet",
	Health = 2,
	MoveSpeed = 4,
	Image = "Betahornet",
	ImageOffset = 1,
	SkillList = { "BetaHornetAtk2" },
	SoundLocation = "/enemy/hornet/",
	Portrait = "enemy/BetaHornet2",
	Flying = true,
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaHornet2")

BetaBurrower1 = Pawn:new{
	Name = "Burrower of Dig",
	Health = 2,
	Armor = false,
	Image = "Betaburrower",
	ImageOffset = 0,
	MoveSpeed = 4,
	Ranged = 1,
	Burrows = true,
	DefaultTeam = TEAM_ENEMY,
	SkillList = {"BetaBurrowerAtk1"},
	ImpactMaterial = IMPACT_INSECT,
	SoundLocation = "/enemy/burrower_2/",
	Portrait = "enemy/BetaBurrower2",
	Pushable = false,
	Tier = TIER_Beta,
}
AddPawn("BetaBurrower1")  

BetaBurrower2 = Pawn:new{
	Name = "Beta Burrower",
	Health = 2,
	Armor = false,
	Image = "Betaburrower",
	ImageOffset = 1,
	MoveSpeed = 4,
	Ranged = 1,
	Burrows = true,
	DefaultTeam = TEAM_ENEMY,
	SkillList = {"BetaBurrowerAtk2"},
	ImpactMaterial = IMPACT_INSECT,
	SoundLocation = "/enemy/burrower_2/",
	Portrait = "enemy/BetaBurrower2",
	Pushable = false,
	Tier = TIER_Beta,
}
AddPawn("BetaBurrower2")  

BetaScorpion1 = Pawn:new{
	Name = "Scorpion of Backsting",
	Health = 3,
	MoveSpeed = 3,
	Image = "Betascorpion",
	ImageOffset = 0,
	SkillList = { "BetaScorpionAtk1" },
	SoundLocation = "/enemy/scorpion/",
	Portrait = "enemy/BetaScorpion2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaScorpion1")

BetaScorpion2 = Pawn:new{
	Name = "Beta Scorpion",
	Health = 5,
	MoveSpeed = 3,
	Image = "Betascorpion",
	ImageOffset = 1,
	SkillList = { "BetaScorpionAtk2" },
	SoundLocation = "/enemy/scorpion/",
	Portrait = "enemy/BetaScorpion2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaScorpion2")

BetaShaman1 = Pawn:new{
	Name = "Plasmodia of Parasitic",
	Health = 2,
	MoveSpeed = 2,
	Image = "Betashaman",
	ImageOffset = 0,
	SkillList = { "BetaShamanAtk1"},
	SoundLocation = "/enemy/shaman/",
	Portrait = "enemy/BetaShaman2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaShaman1")

BetaShaman2 = Pawn:new{
	Name = "Beta Plasmodia",
	Health = 4,
	MoveSpeed = 2,
	Image = "Betashaman",
	ImageOffset = 1,
	SkillList = { "BetaShamanAtk2"},
	SoundLocation = "/enemy/shaman/",
	Portrait = "enemy/BetaShaman2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaShaman2")

BetaTotem1 = Pawn:new{
	Name = "Beta Spore1",
	Health = 1,
	MoveSpeed = 0,
	Minor = true,
	Orbital = true,
	Image = "Betatotem",
	ImageOffset = 0,
	SkillList = { "" },
	SoundLocation = "/enemy/totem/",
	Portrait = "enemy/BetaTotem2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaTotem1")

BetaTotem2 = Pawn:new{
	Name = "Beta Spore2",
	Health = 1,
	MoveSpeed = 0,
	Minor = true,
	Orbital = true,
	Image = "Betatotem",
	ImageOffset = 1,
	SkillList = { "" },
	SoundLocation = "/enemy/totem/",
	Portrait = "enemy/BetaTotem2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaTotem2")

BetaCrab1 = Pawn:new{
	Name = "Crab of Crossfire",
	Health = 2,
	MoveSpeed = 3,
	Image = "Betacrab",
	ImageOffset = 0,
	Ranged = 1,
	SkillList = { "BetaCrabAtk1" },
	SoundLocation = "/enemy/crab/",
	Portrait = "enemy/BetaCrab2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaCrab1")

BetaCrab2 = Pawn:new{
	Name = "Beta Crab",
	Health = 4,
	MoveSpeed = 3,
	Image = "Betacrab",
	ImageOffset = 1,
	Ranged = 1,
	SkillList = { "BetaCrabAtk2" },
	SoundLocation = "/enemy/crab/",
	Portrait = "enemy/BetaCrab2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaCrab2")

BetaBeetle1 = Pawn:new{
	Name = "Beetle of Rushing",
	Health = 4,
	MoveSpeed = 2,
	Image = "Betabeetle",
	ImageOffset = 0,
	-- Ranged = 1,
	SkillList = { "BetaBeetleAtk1" },
	SoundLocation = "/enemy/beetle/",
	Portrait = "enemy/BetaBeetle2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaBeetle1")

BetaBeetle2 = Pawn:new{
	Name = "Beta Beetle",
	Health = 5,
	MoveSpeed = 2,
	Image = "Betabeetle",
	ImageOffset = 1,
	-- Ranged = 1,
	SkillList = { "BetaBeetleAtk2" },
	SoundLocation = "/enemy/beetle/",
	Portrait = "enemy/BetaBeetle2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaBeetle2")

BetaStarfish1 = Pawn:new{
	Name = "Starfish of Flee",
	Health = 2,
	MoveSpeed = 2,
	Image = "Betastarfish",
	ImageOffset = 0,
	Ranged = 1,
	SkillList = { "StarfishAtk1" },
	SoundLocation = "/enemy/starfish/",
	Portrait = "enemy/BetaStarfish2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaStarfish1")

BetaStarfish2 = Pawn:new{
	Name = "Beta Starfish",
	Health = 4,
	MoveSpeed = 2,
	Image = "Betastarfish",
	ImageOffset = 1,
	Ranged = 1,
	SkillList = { "StarfishAtk2" },
	SoundLocation = "/enemy/starfish/",
	Portrait = "enemy/BetaStarfish2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaStarfish2")

BetaSpider1 = Pawn:new{
	Name = "Spider of Evil",
	Health = 2,
	MoveSpeed = 2,
	Image = "Betaspider",
	ImageOffset = 0,
	Jumper = true,
	SkillList = { "BetaSpiderAtk1" },
	SoundLocation = "/enemy/spider/",
	Portrait = "enemy/BetaSpider2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaSpider1")

BetaSpider2 = Pawn:new{
	Name = "Beta Spider",
	Health = 4,
	MoveSpeed = 2,
	Image = "Betaspider",
	ImageOffset = 1,
	Jumper = true,
	SkillList = { "BetaSpiderAtk2" },
	SoundLocation = "/enemy/spider/",
	Portrait = "enemy/BetaSpider2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaSpider2")

BetaWebbEgg1 = Pawn:new{
	Health = 1,
	MoveSpeed = 0,
	Image = "webling_egg1",
	Minor = true,
	IgnoreSmoke = true,
	IsPortrait = false,
	DefaultTeam = TEAM_ENEMY,
	SkillList = { "BetaWebeggHatch1" },
	SoundLocation = "/enemy/spiderling_egg/",
	ImpactMaterial = IMPACT_FLESH,
	VoidShockImmune = true,
	Tier = TIER_Beta,
}
	
AddPawn("WebbEgg1")

BetaBlobber1 = Pawn:new{
	Name = "Blobber of Sticky",
	Health = 2,
	MoveSpeed = 2,
	Image = "Betablobber",
	ImageOffset = 0,
	SkillList = { "BetaBlobberAtk1" },
	SoundLocation = "/enemy/blobber/",
	Portrait = "enemy/BetaBlobber2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaBlobber1")

BetaBlobber2 = Pawn:new{
	Name = "Beta Blobber",
	Health = 4,
	MoveSpeed = 2,
	Image = "Betablobber",
	ImageOffset = 1,
	SkillList = { "BetaBlobberAtk2" },
	SoundLocation = "/enemy/blobber/",
	Portrait = "enemy/BetaBlobber2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_INSECT,
	Tier = TIER_Beta,
}
AddPawn("BetaBlobber2")

BetaBlob1 = {
	Name = "Beta Blob1",
	Health = 1,
	MoveSpeed = 0,
	Image = "Betablob",
	Minor = true,
	SkillList = { },
	SoundLocation = "/enemy/blob_1/",
	Portrait = "enemy/Blob2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_BLOB,
	Tier = TIER_Beta,
}
AddPawn("BetaBlob1") 

BetaBlob2 = {
	Name = "Beta Blob2",
	Health = 1,
	MoveSpeed = 0,
	Image = "Betablob",
	Minor = true,
	SkillList = { },
	SoundLocation = "/enemy/blob_2/",
	Portrait = "enemy/Blob2",
	DefaultTeam = TEAM_ENEMY,
	ImpactMaterial = IMPACT_BLOB,
	Tier = TIER_Beta,
}
AddPawn("BetaBlob2")

local function GetAdjacentStarfishLocs(point)
	local ret = {}
	for i = DIR_START, DIR_END do
  		local curr = point + DIR_VECTORS[i]
  		if Board:GetPawn(curr) and (Board:GetPawn(curr):GetType():sub(1, 12) == "BetaStarfish" ) then
    	ret[#ret+1] = curr
  		end
	end
	return ret
end

local function GetAdjacentStarfishIds(point)
	local ret = {}
	for i = DIR_START, DIR_END do
  		local curr = point + DIR_VECTORS[i]
  		if Board:GetPawn(curr) and (Board:GetPawn(curr):GetType():sub(1, 12) == "BetaStarfish" ) then
			ret[#ret+1] = Board:GetPawn(curr):GetId()
  		end
	end
	return ret
end

local function StarfishFlee(skillEffect, key)
	local starfishesThatMoved = {}
	local starfishesThatPanic = {}
	local reservedTiles = {}
	
	for _, fx in ipairs(extract_table(skillEffect[key])) do
		if fx.iDamage > 0 and fx.iDamage ~= DAMAGE_ZERO then
			local starfishesFleelist = GetAdjacentStarfishIds(fx.loc)
			for _, id in ipairs(starfishesFleelist) do
				starfishesThatPanic[id] = (starfishesThatPanic[id] or 0) + 1
			end	
		end	
	end
	for id, count in pairs(starfishesThatPanic) do
		if count > 1 then
			table.insert(starfishesThatMoved, id)
		end
	end
	for _, fx in ipairs(extract_table(skillEffect[key])) do
		if Board:GetPawn(fx.loc) and (Board:GetPawn(fx.loc):GetType():sub(1, 12) == "BetaStarfish" ) then
			Pushid = Board:GetPawn(fx.loc):GetId()
			if fx.iPush then 
				table.insert(starfishesThatMoved, Pushid) 
			end
		end
	end
	for _, fx in ipairs(extract_table(skillEffect[key])) do
		local starfishLocs = GetAdjacentStarfishLocs(fx.loc)
		if fx.iDamage > 0 and fx.iDamage ~= DAMAGE_ZERO and #starfishLocs > 0 then
			for _, starfishLoc in ipairs(starfishLocs) do
				local moveTo = starfishLoc + DIR_VECTORS[GetDirection(starfishLoc - fx.loc)]
    			local starfishId = Board:GetPawn(starfishLoc):GetId()
    			if not (list_contains(starfishesThatMoved, starfishId) or Board:IsBlocked(moveTo, PATH_GROUND) )  then --and (fx.iPush == moveTo)--and not(Board:IsValid(moveTo)
					table.insert(starfishesThatMoved, starfishId)
      				local move = PointList()
      				move:push_back(starfishLoc)
      				move:push_back(moveTo)
      				--skillEffect:AddCharge(move, NO_DELAY)
					if key == "q_effect" then skillEffect:AddQueuedCharge(move, NO_DELAY) else skillEffect:AddCharge(move, NO_DELAY) end
    			end
  			end  			
		end
	end
end

local function Shaman_DecideDirction(p2)
	local ret
	local max = 0
	for dir = DIR_START, DIR_END do
		local score = 0
		local target = target + DIR_VECTORS[dir]
		while Board:IsValid(target) do
			if Board:GetPawn(target) or Board:GetTerrain(target) == TERRAIN_BUILDING then
				score = score + 1
			end
			target = target + DIR_VECTORS[dir]
    	end
		if score > max then
			max = score
			ret = dir
		end
	end
	return ret
end

local function HostHunt(pawn, weaponId, p1 , p2, skillEffect)
	local mission = GetCurrentMission()
	if weaponId:sub(1, 13) == "BetaShamanAtk" then
		--mission["BetaShaman"..pawn:GetId().."HuntList"] = mission["BetaShaman"..pawn:GetId().."HuntList"] or {}
		--mission["BetaShaman"..pawn:GetId().."HuntList"][1] = Board:GetPawn(p2):GetId()
		--mission["BetaShaman"..pawn:GetId().."HuntList"][2] = Shaman_DecideDirction(p2)
		for _, fx in ipairs(extract_table(skillEffect["q_effect"])) do
			if mission["BetaShaman"..pawn:GetId().."HuntList"] and Board:GetPawn(mission["BetaShaman"..pawn:GetId().."HuntList"][1])then				
				local Newp2 = Board:GetPawn(mission["BetaShaman"..pawn:GetId().."HuntList"]):GetSpace()				
				if fx.iDamage == 0 then fx.loc = Newp2 end
				--LOG("Now targeted "..Board:GetPawn(mission["BetaBlobber"..pawn:GetId().."HuntList"]):GetMechName())
			end
		end		
	end
	if weaponId:sub(1, 14) == "BetaBlobberAtk" then
		--mission["BetaBlobber"..pawn:GetId().."HuntList"] = mission["BetaBlobber"..pawn:GetId().."HuntList"]
		--mission["BetaBlobber"..pawn:GetId().."HuntList"] = Board:GetPawn(p2):GetId() 
		for _, fx in ipairs(extract_table(skillEffect["q_effect"])) do
			if mission["BetaBlobber"..pawn:GetId().."HuntList"] and Board:GetPawn(mission["BetaBlobber"..pawn:GetId().."HuntList"])then				
				local Newp2 = Board:GetPawn(mission["BetaBlobber"..pawn:GetId().."HuntList"]):GetSpace()				
				for dir = DIR_START, DIR_END do					
					if fx.sAnimation == "exploout2_"..dir then
						fx.loc = Newp2 + DIR_VECTORS[dir]
					end
				end		
				if fx.iDamage == 0 then fx.loc = Newp2 end
				--LOG("Now targeted "..Board:GetPawn(mission["BetaBlobber"..pawn:GetId().."HuntList"]):GetMechName())
			end
		end
	end
end

local function HostKill(pawn)
	LOG("killed")
	local mission = GetCurrentMission()
	local list = extract_table(Board:GetPawns(TEAM_ENEMY))
	for _, id in pairs(list) do
		local killer = Board:GetPawn(id)
		if mission["BetaShaman"..id.."HuntList"] and not (Board:GetPawn(mission["BetaShaman"..id.."HuntList"][1])) then
			killer:ClearQueued()
			LOG("BetaShaman"..id.." ClearQueued because host is dead.")
		end
		if mission["BetaBlobber"..id.."HuntList"] and not (Board:GetPawn(mission["BetaBlobber"..id.."HuntList"]))then
			killer:ClearQueued()
			LOG("BetaBlobber"..id.." ClearQueued because host is dead.")
		end
	end
end

local function HostStop()
	local mission = GetCurrentMission()
	local list = extract_table(Board:GetPawns(TEAM_ENEMY))
	if Board:GetTurn() == 1 then 
		LOG("TEAM_PLAYER")
	end
	for _, id in pairs(list) do
		if mission["BetaShaman"..id.."HuntList"] then
			mission["BetaShaman"..id.."HuntList"] = {} or {}
			mission["BetaShaman"..id.."HuntList"][1] = nil
			mission["BetaShaman"..id.."HuntList"][2] = nil
			LOG("BetaShaman"..id.."HuntList Cleaned")
		end
		if mission["BetaBlobber"..id.."HuntList"] then
			mission["BetaBlobber"..id.."HuntList"] = nil
			LOG("BetaBlobber"..id.."HuntList Cleaned")
		end
	end
end

local HOOK_PawnTracked = function(mission, pawn) --clean the host for retarget next turn
	if not mission or pawn then return end

end

local HOOK_PawnUntracked = function(mission, pawn) --clean the host for retarget next turn
	if not mission or pawn then return end
	HostKill(pawn)
end

local HOOK_NextTurn = function(mission) --clean the host for retarget next turn
	if not mission then return end
	HostStop()
end

local HOOK_SkillBuild = function(mission, pawn, weaponId, p1, p2, skillEffect)
	if not mission or not pawn then return end
	StarfishFlee(skillEffect, "effect")
	StarfishFlee(skillEffect, "q_effect")
	HostHunt(pawn, weaponId, p1 , p2, skillEffect)
end

local function EVENT_onModsLoaded()
	--modApiExt:addPawnTrackedHook(HOOK_PawnTracked)
	modapiext:addPawnUntrackedHook(HOOK_PawnUntracked)
	modapiext:addSkillBuildHook(HOOK_SkillBuild)
	--modapiext:addSkillEndHook(HOOK_SkillEnd)
	--modapiext:addPawnPositionChangedHook(HOOK_PawnPositionChanged)
	modApi:addNextTurnHook(HOOK_NextTurn)
	
end

modApi.events.onModsLoaded:subscribe(EVENT_onModsLoaded)