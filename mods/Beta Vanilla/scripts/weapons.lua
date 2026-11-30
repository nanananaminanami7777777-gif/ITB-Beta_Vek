local resourcePath = mod_loader.mods[modApi.currentMod].resourcePath
modApi:appendAsset("img/effects/Betaspiderwebitem.png", resourcePath.."img/effects/Betaspiderwebitem.png")
modApi:appendAsset("img/effects/shotup_smallrocks.png", resourcePath.."img/effects/shotup_smallrocks.png")
modApi:appendAsset("img/effects/stinger_R.png", resourcePath.."img/effects/stinger_R.png")
modApi:appendAsset("img/effects/stinger_U.png", resourcePath.."img/effects/stinger_U.png")

--firefly
-------------------------------------------------------


BetaFireflyAtk1 = Skill:new{
	Name = "Unstable Thorax",
	Description = "Launch a unstable mass of goo either dealing 2 damage and boosted, or Heal 2 and burn.",
	Damage = 2,
	PathSize = 1,	
	Range = RANGE_PROJECTILE,
	Class = "Enemy",
	Icon = "weapons/enemy_firefly1.png",
	Explosion = "ExploFirefly1",
	ImpactSound = "/impact/dynamic/enemy_projectile",
	Projectile = "effects/shot_firefly",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "BetaFirefly1"
	}
}

function BetaFireflyAtk1:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local target = GetProjectileEnd(p1,p2,PATH_PROJECTILE) 
	local damage = SpaceDamage(target, self.Damage)	
	local safefire = SpaceDamage(target, DAMAGE_ZERO)	
	local distance = p1:Manhattan(target)%2	
	if  distance == 1 then
		damage.iDamage = self.Damage
		if Board:GetPawn(target) then damage.sScript = string.format("Board:GetPawn(%s):SetBoosted(true)", Board:GetPawn(target):GetId()) end
		--if Board:GetPawn(target) then damage.iRegen = 1 end
	else
		damage.iDamage = -self.Damage
		damage.iFire = 1
	end
	damage.sAnimation = self.Explosion
	ret:AddQueuedProjectile(damage, self.Projectile)
	return ret
end

function BetaFireflyAtk1:GetTargetScore(p1,p2)
	--Beta Firefly need to damage player in odd distance and heal vek in even distance
	local target = GetProjectileEnd(p1,p2,PATH_PROJECTILE) 
	local distance = (p1:Manhattan(target))%2
	local ret = 0
	if Board:GetTerrain(target) == TERRAIN_BUILDING	then	
		if  distance == 1 then		
			ret = ret + 5
		end
	end
	if 	Board:IsPawnSpace(target)	then--check if unit
		if  distance == 1 then	--odd for damage
			if Board:GetPawn(target):GetTeam() == TEAM_PLAYER	then 
				ret = ret + 5 
			else
				ret = ret - 5
			end
		else	--even for heal
			if Board:GetPawn(target):GetTeam() == TEAM_ENEMY and Board:GetPawn(target):IsQueued() then 
				ret = ret + 5
			else
				ret = ret - 5	
			end
		end
	end
    return ret
end



----------|||------------

BetaFireflyAtk2 = BetaFireflyAtk1:new{
	Name = "Volatile Thorax",
	Description = "Launch a unstable mass of goo either dealing 4 damage and boosted, or Heal 4 and burn.",
	Damage = 4,
	Range = RANGE_PROJECTILE,
	Class = "Enemy",
	Icon = "weapons/enemy_firefly2.png",
	Explosion = "ExploFirefly2",
	ImpactSound = "/impact/dynamic/enemy_projectile",
	Projectile = "effects/shot_firefly",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "BetaFirefly2"
	}
}

BetaFireflyAtkB = BetaFireflyAtk2:new{Damage=3, Class = "Enemy",Name = "Piercing Thorax", Description = "Launch a phasing mass of goo dealing 3 damage to the first two targets hit.",}

--Hornet
----------------------

BetaHornetAtk1 = Skill:new{
	Name = "Proliferation Stringer",
	Description = "Stab the target for 2 damage. Spawn Hornet of Proliferation on kill",
	Damage = 2,
	PathSize = 1,
	Class = "Enemy",
	Icon = "weapons/enemy_hornet1.png",
	TargetBehind = false,
	TipImage = {
		Unit = Point(2,1),
		Enemy = Point(2,2),
		Building = Point(2,3),
		Target = Point(2,2),
		CustomPawn = "BetaHornet1"
	}
}

function BetaHornetAtk1:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)	
	local user = Board:GetPawn(p1)
	local damage = SpaceDamage(p2,self.Damage)
	local damage2 = SpaceDamage(p2+DIR_VECTORS[direction],self.Damage)
	damage.sAnimation = "explohornet_"..direction

	if Board:IsDeadly(damage, user) then 
		if self.TargetBehind then
			damage.sPawn = "BetaHornet2" 
		else
			damage.sPawn = "BetaHornet1" 
		end
		damage.bKO_Effect = true --this is just visuals
	end

	if Board:IsDeadly(damage2, user) then 
		damage2.sPawn = "BetaHornet2" 
		damage.bKO_Effect = true --this is just visuals
	end

	ret:AddQueuedMelee(p1,damage, 0.25)
	if self.TargetBehind then
		ret:AddQueuedDamage(damage2)
	end
	return ret
end	

----------|||------------

BetaHornetAtk2 = BetaHornetAtk1:new{
	Name = "Parasitic Stringer",
	Description = "Stab 2 tiles in front of the unit for 4 damage. Spawn BetaHornet on kill",
	Damage = 4,
	PathSize = 1,
	Class = "Enemy",
	Icon = "weapons/enemy_hornet2.png",
	TargetBehind = true,
	TipImage = {
		Unit = Point(2,1),
		Enemy = Point(2,2),
		Building = Point(2,3),
		Target = Point(2,2),
		CustomPawn = "BetaHornet2"
	}
}

BetaHornetAtkB = BetaHornetAtk2:new{Damage = 6, Class = "Enemy", Name = "Impaling Stringer"}

--Leaper
----------------------

BetaLeaperAtk1_StarfishAtk = Skill:new{
	Name = "Split Fangs",
	Description = "preparing to strike a target for 3 damage, attack two oblique tiles if other veks on side or behind.",
	PathSize = 1,
	Icon = "weapons/enemy_scorpion1.png",	
	Damage = 3,
	Class = "Enemy",
	LaunchSound = "",
	SoundBase = "/enemy/scorpion_soldier_1",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Enemy2 = Point(1,2),
		Target = Point(2,1),
		CustomPawn = "BetaLeaper1"
	}
}

function BetaLeaperAtk1_StarfishAtk:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)	
	local SecondFrom = false

	local damage = SpaceDamage(p2,self.Damage)
	local count = 0

	damage.sAnimation = "SwipeClaw2"
	damage.sSound = self.SoundBase.."/attack"

	for j = 1,3 do	--check if onther vek from behind or side
		if Board:IsPawnSpace(p1 + DIR_VECTORS[(direction + j)% 4]) and Board:GetPawn(p1 + DIR_VECTORS[(direction + j)% 4]):GetTeam() == TEAM_ENEMY then 
			SecondFrom = true
		else
			count = count + 1
		end
	end
	if count == 3 then 
		SecondFrom = false
		count = 0
	end
	if SecondFrom then
		damage.loc = p2 + DIR_VECTORS[(direction + 1)% 4]
		ret:AddQueuedDamage(damage)
		damage.loc = p2 + DIR_VECTORS[(direction - 1)% 4]
		ret:AddQueuedDamage(damage)
	else
		ret:AddQueuedMelee(p1,damage)
	end
	return ret
end	 

----------|||------------

BetaLeaperAtk2_StarfishAtk = BetaLeaperAtk1_StarfishAtk:new{
	Name = "Double Fangs",
	Description = "preparing to strike a target for 5 damage, attack two oblique tiles if other veks on side or behind.",
	PathSize = 1,
	Icon = "weapons/enemy_scorpion2.png",	
	Damage = 5,
	Class = "Enemy",
	LaunchSound = "",
	SoundBase = "/enemy/scorpion_soldier_2",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Enemy2 = Point(1,2),
		Target = Point(2,1),
		CustomPawn = "BetaLeaper2"
	}
}

BetaLeaperAtkB_StarfishAtk = BetaLeaperAtk2_StarfishAtk:new{Damage = 5, Class = "Enemy", Name = "Rending Fangs"}

--Scorpion
----------------------
BetaScorpionAtk1 = Skill:new{
	Name = "Backsting Spinneret",
	Description = "Web an adjacent target, preparing to fire a short-ranged artillery shot from behind for 1 damage.",
	PathSize = 1,
	Icon = "weapons/enemy_scorpion1.png",	
	Damage = 1,
	Range = 1,
	Class = "Enemy",
	LaunchSound = "",
	SoundBase = "/enemy/scorpion_soldier_1",
	ImpactSound = "/impact/generic/explosion",
	Projectile = "effects/shotup_crab1.png",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "BetaScorpion1"
	}
}

function BetaScorpionAtk1:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local p3 = p1 + DIR_VECTORS[(direction + 2)% 4]	--behind
	local damage = SpaceDamage(p2, self.Damage)

	--case1:p2 had unit but p3 empty: artillery from p3 to p2 , do damage
	--case2:p3 had unit but p2 empty: p3 leap to p2 and damage
	--case3:both p2 and p3 had unit: attack canceled.

	SkillEffect["New_AddQueuedArtillery"] = function(self, origin, damage, graphics, delay) -- add our own queued artillery that can start from anywhere
        local fx = SkillEffect()
        fx["AddArtillery"](fx, origin, damage, graphics, delay)
        self.q_effect:AppendAll(fx.effect)
    end

	ret:AddDamage(SoundEffect(p2,self.SoundBase.."/attack_web"))
	ret:AddGrapple(p1,p2,"hold")	

	

	if Board:IsPawnSpace(p3) then
		if	not Board:IsBlocked(p2, PATH_PROJECTILE) then 
				-- actual leap via script to hide preview.
				ret:AddQueuedScript(string.format([[
					local leap = PointList();
					leap:push_back(%s);
					leap:push_back(%s);
					fx = SkillEffect();
					fx:AddLeap(leap, NO_DELAY);
					Board:AddEffect(fx);
				]], p3:GetString(), p2:GetString()))
				damage.loc = p3
				ret:AddQueuedDamage(damage)
		else
			ret:AddQueuedDelay(0.75)
			ret:AddQueuedScript("Board:AddAlert(".. p1:GetString() ..", 'ATTACK BLOCKED')")
		end
	else
		ret:New_AddQueuedArtillery(p3, damage, self.Projectile, 0)
	end
	return ret
end	

function BetaScorpionAtk1:GetTargetScore(p1,p2)
	local ret = 0
	if Board:GetTerrain(p2) == TERRAIN_BUILDING then ret = ret + 5 end
	if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_PLAYER then
		if Board:GetPawn(p2):IsFrozen() then 
				ret = ret - 5 
		else
				ret = ret + 5
			end 
		end 
		if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_ENEMY then
			if Board:GetPawn(p2):IsFrozen() then
				ret = ret + 5
			else
				ret = ret - 5
			end
		end
    return ret
end

----------|||------------

BetaScorpionAtk2 = BetaScorpionAtk1:new{
	Name = "Backsting Spinneret",
	Description = "Web an adjacent target, preparing to fire a short-ranged artillery shot from behind for 3 damage.",
	PathSize = 1,
	Icon = "weapons/enemy_scorpion2.png",	
	Damage = 3,
	Range = 1,
	Class = "Enemy",
	LaunchSound = "",
	SoundBase = "/enemy/scorpion_soldier_2",
	ImpactSound = "/impact/generic/explosion",
	Projectile = "effects/shotup_crab2.png",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "BetaScorpion2"
	}
}

BetaScorpionAtkB = BetaScorpionAtk2:new{Damage = 4, Class = "Enemy", Name = "Rupturing Spinneret"}

--Beetle
----------------------
BetaBeetleAtk1 = Skill:new{
	Name = "Accelerating Pincers",
	Description = "Charge forward to deal 4 damage and push everything adjacent, dealing 1 self-damage.",
	Damage = 0,
	Class = "Enemy",
	LaunchSound = "/enemy/beetle_1/attack_charge",
	Icon = "weapons/brute_beetle.png",
	PathSize = 1,--just needs to target immediately adjacent locations
	Explosion = "ExploAir1",
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,3),
		Enemy = Point(2,1),
		CustomPawn = "BetaBeetle1",
	}
}

function BetaBeetleAtk1:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local target = GetProjectileEnd(p1,p2,PATH_GROUND)
	local doDamage = (p1:Manhattan(target))
	if not Board:IsBlocked(target,PATH_GROUND) then -- dont attack an empty edge square, just run to the edge
		doDamage = 0
		target = target + DIR_VECTORS[direction]
	end
	if not Board:IsPawnSpace(target) and (Board:GetTerrain(target) == TERRAIN_WATER or Board:GetTerrain(target) == TERRAIN_HOLE) then --run into water/hole and die!
		doDamage = 0
		target = target + DIR_VECTORS[direction]
	end
	local dest = target - DIR_VECTORS[direction]
	ret:AddQueuedCharge(Board:GetSimplePath(p1, dest), FULL_DELAY)

	if doDamage == 1 then 
		damage = SpaceDamage(target, self.Damage)
		damage.sAnimation = "ExploAir2"
		damage.sSound = "/enemy/beetle_1/attack_impact"
		ret:AddQueuedDamage(damage)
	end

	if doDamage == 2 then 
		damage = SpaceDamage(target, self.Damage + 2, direction)
		damage.sAnimation = "ExploAir2"
		damage.sSound = "/enemy/beetle_1/attack_impact"
		ret:AddQueuedDamage(damage)
	end

	if doDamage >=3 then 
		for i = DIR_START, DIR_END do
			local curr = dest + DIR_VECTORS[i]
			local damage = SpaceDamage(curr, self.Damage + 4, i)
			damage.sAnimation = "exploout2_"..i
			ret:AddQueuedDamage(damage)
		end
		local selfDamage = SpaceDamage(dest, 1)
		selfDamage.sAnimation = "ExploArt2"
		selfDamage.sSound = "/enemy/beetle_1/attack_impact"
		ret:AddQueuedDamage(selfDamage)
	end
	
	return ret
end

----------|||------------
BetaBeetleAtk2 = BetaBeetleAtk1:new{
	Name = "Rushing Pincers",
	Description = "Charge forward to deal up to 5 damage and push everything adjacent, dealing 1 self-damage.",
	Damage = 1,
	Class = "Enemy",
	LaunchSound = "/enemy/beetle_1/attack_charge",
	Icon = "weapons/brute_beetle.png",
	PathSize = 1,--just needs to target immediately adjacent locations
	Explosion = "ExploAir1",
	TipImage = {
		Unit = Point(2,4),
		Target = Point(2,3),
		Enemy = Point(2,1),
		CustomPawn = "BetaBeetle2",
	}
}

BetaBeetleAtkB = BetaBeetleAtk2:new{Damage = 5, Class = "Enemy", Name = "Cataclysmic Pincers"}

--Scarab
----------------------
BetaScarabAtk1 = LineArtillery:new{   
	ArtillerySize = 2,
	Name = "Loose Glands",
	Description = "Lob an artillery shot at a single target for 1 damage.",
	Explosion = "ExploArt1",
	Damage = 1,
	Class = "Enemy",
	Icon = "weapons/enemy_crab1.png",
	ImpactSound = "/impact/generic/explosion",
	Projectile = "effects/shotup_crab1.png",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(3,5),
		Building = Point(2,1),
		Target = Point(3,5),
		CustomPawn = "BetaScarab1"
	}
}

function BetaScarabAtk1:GetTargetArea(p1, p2)
    local ret = PointList()
    for i = DIR_START, DIR_END do
		local j = p1+DIR_VECTORS[i]*2
        ret:push_back(j + DIR_VECTORS[(i-1)%4])
		ret:push_back(j + DIR_VECTORS[(i+1)%4])
    end
    return ret
end

function BetaScarabAtk1:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	ret:AddQueuedArtillery(SpaceDamage(p2, self.Damage),self.Projectile, NO_DELAY)
	return ret
end

function BetaScarabAtk1:GetTargetScore(p1 , p2)
	local ret = 0
	if Board:GetTerrain(p2) == TERRAIN_BUILDING then ret = ret + 5 end
	if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_PLAYER then
		if Board:GetPawn(p2):IsFrozen() then 
				ret = ret - 5 
		else
				ret = ret + 5
			end 
		end 
		if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_ENEMY then
			if Board:GetPawn(p2):IsFrozen() then
				ret = ret + 5
			else
				ret = ret - 5
			end
		end
    return ret
end

----------|||------------

BetaScarabAtk2 = BetaScarabAtk1:new{   
	Name = "Loose Glands",
	Description = "Lob an artillery shot at a single target for 3 damage.",
	Explosion = "ExploArt1",
	Damage = 3,
	Class = "Enemy",
	Icon = "weapons/enemy_crab2.png",
	ImpactSound = "/impact/generic/explosion",
	Projectile = "effects/shotup_crab2.png",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(3,5),
		Building = Point(2,1),
		Target = Point(3,5),
		CustomPawn = "BetaScarab2"
	}
}

BetaScarabAtkB = BetaScarabAtk2:new{Damage = 5,Class = "Enemy",Name = "Stuttering Glands"}

--Centipede
----------------------

BetaCentipedeAtk1 = Skill:new{
	Name = "Airbursting Vomit",
	Description = "Launch a volatile mass of goo, dealing 1 damage and applying A.C.I.D. on nearby units.",
	Damage = 1,
	PathSize = 1,
	Range = RANGE_PROJECTILE,
	Class = "Enemy",
	Icon = "weapons/enemy_firefly1.png",
	Explosion = "ExploFirefly1",
	ImpactSound = "/impact/dynamic/enemy_projectile",
	Projectile = "effects/shot_firefly1",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Target = Point(2,2),
		Acid = Point(3,3),
		CustomPawn = "BetaCentipede1"
	}
}

function BetaCentipedeAtk1:GetTargetScore(p1,p2)--Loose Cannon
	local ret = 0
	local effect = SkillEffect()
	local direction = GetDirection(p2 - p1)
    local target = p1 + DIR_VECTORS[direction]
	local Airburst = false

    while not Board:IsBlocked(target, PATH_PROJECTILE) do --airbrust check
		if Board:GetPawn(target) or Board:GetTerrain(target) == TERRAIN_BUILDING then
			break
		end
		for i = -1, 1, 2 do	
			if Board:GetPawn(target + DIR_VECTORS[(direction+i)%4]) or Board:GetTerrain(target + DIR_VECTORS[(direction+i)%4]) == TERRAIN_BUILDING then
				Airburst = true
			end
		end	
		if Airburst then
			break
        else 
			target = target + DIR_VECTORS[direction]
		end
    end

    if not Board:IsValid(target) then	--for map edge
        target = target - DIR_VECTORS[direction]
		Airburst = false
    end 

	if Board:GetTerrain(target) == TERRAIN_BUILDING then ret = ret + 5 end
	if Board:GetPawn(target) and Board:GetPawn(target):GetTeam() == TEAM_PLAYER then
		if Board:GetPawn(target):IsFrozen() then 
			ret = ret - 5 
		else
			ret = ret + 5
		end 
	end
	if Board:GetPawn(target) and Board:GetPawn(target):GetTeam() == TEAM_ENEMY then
		if Board:GetPawn(target):IsFrozen() then
			ret = ret + 5
		else
			ret = ret - 5
		end
	end

    return ret	
end

--function GetProjectileEnd(p1,p2,profile)
--    profile = profile or PATH_PROJECTILE
--    local direction = GetDirection(p2 - p1)
--    local target = p1 + DIR_VECTORS[direction]
--
--    while not Board:IsBlocked(target, profile) do
--        target = target + DIR_VECTORS[direction]
--    end
--
--    if not Board:IsValid(target) then
--        target = target - DIR_VECTORS[direction]
--    end
--    
--    return target
--end

function BetaCentipedeAtk1:GetSkillEffect(p1,p2)--check every tiles that adjacent to empty tile, if it had pawn then explode.
	local ret = SkillEffect()			
	local direction = GetDirection(p2 - p1)
    local target = p1 + DIR_VECTORS[direction]
	local Airburst = false

    while not Board:IsBlocked(target, PATH_PROJECTILE) do --airbrust check
		if Board:GetPawn(target) or Board:GetTerrain(target) == TERRAIN_BUILDING then
			break
		end

		for i = -1, 1, 2 do	
			if Board:GetPawn(target + DIR_VECTORS[(direction+i)%4]) or Board:GetTerrain(target + DIR_VECTORS[(direction+i)%4]) == TERRAIN_BUILDING then
				Airburst = true
			end
		end	
		if Airburst then
			break
        else 
			target = target + DIR_VECTORS[direction]
		end
    end

    if not Board:IsValid(target) then	--for map edge
        target = target - DIR_VECTORS[direction]
		Airburst = false
    end 
		
	local damage1 = SpaceDamage(target, self.Damage)
	local damage2 = SpaceDamage(target + DIR_VECTORS[(direction + 1)% 4], self.Damage)
	local damage3 = SpaceDamage(target + DIR_VECTORS[(direction - 1)% 4], self.Damage)
	
	damage1.iAcid = 1
	damage2.iAcid = 1
	damage3.iAcid = 1
	
	ret:AddQueuedProjectile(damage1,self.Projectile)
	if Airburst then
		ret:AddQueuedDamage(damage2)
		ret:AddQueuedDamage(damage3)
	end	
	--ret.path = Board:GetSimplePath(p1, target)	
	return ret
end

----------|||------------

BetaCentipedeAtk2 = BetaCentipedeAtk1:new{
	Name = "Airbursting Vomit",
	Description = "Launch a volatile mass of goo, dealing 2 damage and applying A.C.I.D. on nearby units.",
	Damage = 2,
	PathSize = 1,
	Range = RANGE_PROJECTILE,
	Class = "Enemy",
	Icon = "weapons/enemy_firefly2.png",
	Explosion = "ExploFirefly2",
	ImpactSound = "/impact/dynamic/enemy_projectile",
	Projectile = "effects/shot_firefly2",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Target = Point(2,2),
		Acid = Point(3,3),
		CustomPawn = "BetaCentipede2"
	}
}


BetaCentipedeAtkB = BetaCentipedeAtk2:new{Damage=3, Class = "Enemy",Name = "Dissolving Bile", Description = "Swallows A.C.I.D. on adjacent tiles to heal, then releases acidic vomit on adjacent tiles, dealing 3 damage. Applies A.C.I.D. on the user.",}

--Crab
----------------------

BetaCrabAtk1 = LineArtillery:new{   
	Name = "Crossfire Expulsions",
	Description = "Launch artillery attack on a tile and launch a unstable mass of goo for both 2 damage.",
	ArtillerySize = 5,
	Explosion = "ExploArt1",
	Damage = 1,
	Type = 2, 
	Class = "Enemy",
	Icon = "weapons/enemy_crab1.png",
	ImpactSound = "/impact/generic/explosion",
	Projectile = "effects/shotup_crab1.png",
	Projectile2 = "effects/shot_firefly",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Enemy2 = Point(2,0),
		Building = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "Crab1"
	}
}

function BetaCrabAtk1:GetSkillEffect(p1, p2)	--Code should be very short if not for a cleaner preview
	local ret = SkillEffect()
	local dir = GetDirection(p2 - p1)
	local target = GetProjectileEnd(p1,p2,PATH_PROJECTILE) 

	ret:AddQueuedArtillery(SpaceDamage(p2, self.Damage), self.Projectile)
	ret:AddQueuedProjectile(SpaceDamage(target, self.Damage), self.Projectile2)
	return ret
end

----------|||------------

BetaCrabAtk2 = BetaCrabAtk1:new{   
	Name = "Crossfire Expulsions",
	Description = "Launch artillery attack on a tile and launch a unstable mass of goo for both 2 damage.",
	ArtillerySize = 5,
	Explosion = "ExploArt1",
	Damage = 2,
	Type = 2, 
	Class = "Enemy",
	Icon = "weapons/enemy_crab2.png",
	ImpactSound = "/impact/generic/explosion",
	Projectile = "effects/shotup_crab2.png",
	Projectile2 = "effects/shot_firefly",
	TipImage = {
		Unit = Point(2,4),
		Enemy = Point(2,2),
		Enemy2 = Point(2,0),
		Building = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "Crab2"
	}
}

BetaCrabAtkB = BetaCrabAtk2:new{Damage = 3, Class = "Enemy", Name = "Unrelenting Expulsions"}

--Bouncer
----------------------

BetaBouncerAtk1_StarfishAtk = Skill:new{
	Name = "V-Horns",
	Description = "Deal 1 damage to the target then bounce backwards.",
	PathSize = 1,
	Damage = 1,
	Range = 1,
	Class = "Enemy",
	LaunchSound = "",
	SoundBase = "/enemy/bouncer_1",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		Building = Point(2,0),
		CustomPawn = "BetaBouncer1"
	}
}

function BetaBouncerAtk1_StarfishAtk:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	local dirback = GetDirection(p1 - p2)
	local SecondFrom = false
	local count = 0
	local damage = SpaceDamage(p1, 0, dirback)
	damage.sAnimation = "airpush_"..dirback
	ret:AddQueuedDamage(damage)
	
	damage = SpaceDamage(p2,self.Damage, direction)
	damage.sAnimation = "SwipeClaw2"
	damage.sSound = self.SoundBase.."/attack"

	for j = 1,3 do	--check if onther vek from behind or side
		if Board:IsPawnSpace(p1 + DIR_VECTORS[(direction + j)% 4]) and Board:GetPawn(p1 + DIR_VECTORS[(direction + j)% 4]):GetTeam() == TEAM_ENEMY then 
			SecondFrom = true
		else
			count = count + 1
		end
	end
	if count == 3 then 
		SecondFrom = false
		count = 0
	end
	if SecondFrom then
		damage.loc = p2 + DIR_VECTORS[(direction + 1)% 4]
		ret:AddQueuedDamage(damage)
		damage.loc = p2 + DIR_VECTORS[(direction - 1)% 4]
		ret:AddQueuedDamage(damage)
	else
		ret:AddQueuedDamage(damage)
	end

	return ret
end	

----------|||------------

BetaBouncerAtk2_StarfishAtk = BetaBouncerAtk1_StarfishAtk:new{
	Name = "V-Horns",
	Description = "Deal 3 damage to the target then bounce backwards.",
	PathSize = 1,
	Damage = 3,
	Range = 1,
	Class = "Enemy",
	LaunchSound = "",
	SoundBase = "/enemy/bouncer_2",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		Building = Point(2,0),
		CustomPawn = "BetaBouncer2"
	}
}

BetaBouncerAtkB = BetaBouncerAtk2_StarfishAtk:new{Damage=4, Class = "Enemy",Name = "Shattering Horns", Description = "Deal 4 damage to the target and pushes it, then pushes itself into the target's tile.",}

--Gastropod
----------------------

BetaBurnbugAtk1 = Skill:new{
	Damage = DAMAGE_DEATH,
	Class = "Enemy",
	Name = "Devouring Proboscis",
	Description = "Grapple for Deadly damage against lower health units, pulling the Vek towards objects or units to the Vek.",
	LaunchSound = "/enemy/burnbug_1/attack_launch",
	PullSound = "/enemy/burnbug_1/attack_pull",
	PathSize = 8,
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,0),
		Target = Point(2,1),
		Mountain = Point(2,4),
		CustomPawn = "BetaBurnbug1",
	}
}

function BetaBurnbugAtk1:GetSkillEffect(p1,p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)	
	local target = p1 + DIR_VECTORS[direction]
	local kill = self.Damage
	
	while not Board:IsBlocked(target, PATH_PROJECTILE) and Board:IsValid(target) do
		target = target + DIR_VECTORS[direction]
	end
	
	local valid = true
	
	if not Board:IsValid(target) then
		valid = false
		target = target - DIR_VECTORS[direction]
	end
	
	local damage = SpaceDamage(target)
	damage.bHidePath = true
	ret:AddQueuedProjectile(damage,"effects/shot_grapple")
	
	--killing time
	if Board:GetPawn(target) and Board:GetPawn(p1) then
		if (Board:GetPawn(p1):GetHealth()) > (Board:GetPawn(target):GetHealth()) then
			kill = DAMAGE_DEATH
		else
			kill = DAMAGE_ZERO
		end	
	end

	damage = SpaceDamage(target, kill)
	damage.sSound = self.PullSound
	ret:AddQueuedDamage(damage)
	
	--ret:AddDelay(0.1)
	
	if not valid or (Board:IsPawnSpace(target) and not Board:GetPawn(target):IsGuarding()) then	-- If it's a pawn
		ret:AddQueuedCharge(Board:GetSimplePath(target, p1 + DIR_VECTORS[direction]), FULL_DELAY)
	elseif Board:IsBlocked(target, PATH_GROUND) then     --If it's an obstruction
		ret:AddQueuedCharge(Board:GetSimplePath(p1, target - DIR_VECTORS[direction]), FULL_DELAY)	
	end
		
	--[[
	damage = SpaceDamage(p1 + DIR_VECTORS[direction], 0)
	damage.iFire = 1
	ret:AddDamage(damage)
]]
	return ret
end

----------|||------------

BetaBurnbugAtk2 = BetaBurnbugAtk1:new{
	Damage = DAMAGE_DEATH,
	Class = "Enemy",
	Name = "Gluttony Proboscis",
	Description = "Grapple for Deadly damage against lower health units, pulling the Vek towards objects or units to the Vek.",
	LaunchSound = "/enemy/burnbug_1/attack_launch",
	PullSound = "/enemy/burnbug_1/attack_pull",
	PathSize = 8,
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,0),
		Target = Point(2,1),
		Mountain = Point(2,4),
		CustomPawn = "BetaBurnbug2",
	}
}

BetaBurnbugAtkB = BetaBurnbugAtk2:new{Damage = 0,Class = "Enemy",Name = "Thrashing Proboscis"}

--Mosquito
----------------------

BetaMosquitoAtk1 = Skill:new{
	PathSize = 1,
	Damage = 1,
	Range = 1,
	Name = "Burning Tentacles",
	Description = "Smoke the target, preparing to whip it for 1 damage and burn, will seek burning with high priority",
	Class = "Enemy",
	LaunchSound = "",
	SoundBase = "/enemy/mosquito_1",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "BetaMosquito1"
	}
}

function BetaMosquitoAtk1:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local direction = GetDirection(p2 - p1)
	
	local sound = SpaceDamage(p2)
	ret:AddDamage(SoundEffect(p2,self.SoundBase.."/attack_smoke"))
	local damage = SpaceDamage(p2,0)
	damage.sAnimation = ""
	damage.iSmoke = 1
	ret:AddDamage(damage)

	damage = SpaceDamage(p2,self.Damage)
	damage.sSound = self.SoundBase.."/attack"
	damage.sAnimation = "explomosquito_"..direction
	damage.sScript = string.format("Board:SetFire(%s, %s)", p2:GetString(), "true")
	ret:AddQueuedMelee(p1, damage)
	return ret
end	

function BetaMosquitoAtk1:GetTargetScore(p1,p2)
	--Heatseeking
	local ret = 0
	if Board:GetTerrain(p2) == TERRAIN_BUILDING then ret = ret + 5 end
	if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_PLAYER then
		if Board:GetPawn(p2):IsFire() then ret = ret + 15 end
		if Board:GetPawn(p2):IsFrozen() then 
				ret = ret - 5 
		else
				ret = ret + 5
			end 
		end 
		if Board:GetPawn(p2) and Board:GetPawn(p2):GetTeam() == TEAM_ENEMY then
			if Board:GetPawn(p2):IsFrozen() then
				ret = ret + 5
			else
				ret = ret - 5
			end
		end
    return ret
end

----------|||------------

BetaMosquitoAtk2 = BetaMosquitoAtk1:new{
	PathSize = 1,
	Damage = 3,
	Range = 1,
	Name = "Burning Tentacles",
	Description = "Smoke the target, preparing to whip it for 1 damage and burn, will seek burning with high priority",
	Class = "Enemy",
	LaunchSound = "",
	SoundBase = "/enemy/mosquito_1",
	TipImage = {
		Unit = Point(2,2),
		Enemy = Point(2,1),
		Target = Point(2,1),
		CustomPawn = "BetaMosquito2"
	}
}

BetaMosquitoAtkB = BetaMosquitoAtk2:new{Damage = 4,Class = "Enemy",Name = "Tempest Tentacles"}

--Tumblebug
----------------------
BetaDungAtk1 = DungAtk1:new{	--tumblebug
	Damage = 3,
	PathSize = 1,
	RockCount = 1,
	Name = "Overkill Prizes",
	Description = "Create an boulder, preparing to destroy it next turn by attacking it for 3 damage, causing a explosion when destroyed.",
	Class = "Enemy",
	SoundId = "dung_1",
	LaunchSound = "",
	Explosion = "ExploAir1",
	Deployed = "Wall",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Building = Point(3,2),
		Target = Point(2,2),
		CustomPawn = "BetaDung1"
	}
}

function BetaDungAtk1:GetTargetScore(p1,p2)
	--Beta Tumblebug creates bombs(), so it wants empty spaces adjacent to stuff
	local ret = 0
	if Board:IsBlocked(p2, PATH_GROUND) or Board:IsSmoke(p2) then return -100 end
	for j = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[j]
		local pawn = Board:GetPawn(curr)
		if Board:GetTerrain(curr) == TERRAIN_BUILDING then ret = ret + 5 end
		if pawn and pawn:GetTeam() == TEAM_PLAYER then ret = ret + 5 end
		if pawn and pawn:GetTeam() == TEAM_ENEMY and pawn:IsQueued() then ret = ret - 5 end
	end
    return ret
end

function BetaDungAtk1:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local spawn = SpaceDamage(p2, 0)
	local dir = GetDirection(p2 - p1)
	spawn.sPawn = self.Deployed

	if self:CanSpawnRock(p2) then
		ret:AddSound("/enemy/"..self.SoundId.."/spawn_rock")
		ret:AddMelee(p1, spawn)
	end	

	local queued_attack = SpaceDamage(p2, self.Damage)
	queued_attack.sSound = "/enemy/"..self.SoundId.."/attack"
	queued_attack.sAnimation = "explorocker_"..dir
	ret:AddQueuedMelee(p1,queued_attack)

	if Board:IsDeadly(queued_attack, Board:GetPawn(p1)) then 
		queued_attack.bKO_Effect = true --this is just visuals
		queued_attack.sAnimation = "ExploArt2"
		queued_attack.sSound = "/enemy/beetle_1/attack_impact"
		for j = DIR_START, DIR_END do
		local curr = p2 + DIR_VECTORS[j]
		local boom = SpaceDamage(curr, 1)
		boom.sAnimation = "exploout2_"..j
		ret:AddQueuedDamage(boom)
		end	
	end
	return ret
end

----------|||------------

BetaDungAtk2 = BetaDungAtk1:new{	--tumblebug
	Damage = 5,
	PathSize = 1,
	RockCount = 1,
	Name = "Overkill Prizes",
	Description = "Create an boulder, preparing to destroy it next turn by attacking it for 5 damage, causing a explosion when destroyed.",
	Class = "Enemy",
	SoundId = "dung_2",
	LaunchSound = "",
	Deployed = "Wall",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Building = Point(3,2),
		Target = Point(2,2),
		CustomPawn = "BetaDung2"
	}
}

BetaDungAtkB = BetaDungAtk2:new{AlsoQueued = true,Class = "Enemy",Name = "Combustible Prizes", Description = "Create an explosive boulder and set it on fire, then prepares to create another.",}
--sorry Jefepato --loled by HK

--Moth
----------------------

BetaMothAtk1 = LineArtillery:new{   
	Name = "Shockwave Pellets",
	Description = "Launch an artillery attack for 1 damage and cause 2 shockwaves, pushing toward shooter and behind target.",
	ArtillerySize = 5,
	Explosion = "ExploArt1",
	Damage = 1,
	Class = "Enemy",
	ImpactSound = "/enemy/moth_1/attack_impact",
	LaunchSound = "/enemy/moth_1/attack_launch",
	Projectile = "effects/shotup_crab1.png",
	Projectile2 = "effects/shot_firefly",
	TipImage = {
		Unit = Point(2,3),
		Enemy = Point(2,1),
		Enemy2 = Point(1,3),
		Target = Point(2,1),
		CustomPawn = "BetaMoth1"
	}
}

function BetaMothAtk1:GetSkillEffect(p1, p2)
	local ret = SkillEffect()
	local dir = GetDirection(p2-p1)
	local dir2 = GetDirection(p1-p2)	--backward
	local pushtarget = GetProjectileEnd(p1,p2,PATH_PROJECTILE)  
	local pushtarget2 = GetProjectileEnd(p2,p1,PATH_PROJECTILE)  --backward
	
	local damage = SpaceDamage(p1, 0)
	damage.sAnimation = "airpush_"..dirback

	SkillEffect["New_AddQueuedProjectile"] = function(self, origin, damage, graphics, delay) -- add our own queued artillery that can start from anywhere
    	local fx = SkillEffect()
    	fx["AddProjectile"](fx, origin, damage, graphics, delay)
    	self.q_effect:AppendAll(fx.effect)
	end

	damage = SpaceDamage(p2, self.Damage)
	ret:AddQueuedArtillery(damage, self.Projectile)
	
	return ret
end



BetaMothAtkB = BetaMothAtk2:new{Damage = 5, Class = "Enemy", Name = "Anathema Pellets"}


--Plasmodia
----------------------
BetaShamanAtk1a = Skill:new{ 
	Name = "Parasitic Spores",
	Description = "Launch a short-lived Beta Spore on target.",
	MyPawn = "BetaTotem1", 
	Damage = 1,
	PathSize = 1,
	Class = "Enemy",	
	MyArtillery =  "advanced/effects/shotup_totem1.png",
	ImpactSound = "/enemy/shaman_1/attack_impact",
	LaunchSound = "/enemy/shaman_1/attack_launch",
	Explosion = "",
	DualSpawn = false,
	TipImage = {
		CustomPawn = "BetaShaman1",
		Unit = Point(3,3),
		Target = Point(3,1),
		Second_Origin = Point(3,1),
		Second_Target = Point(1,1),
		Enemy = Point(1,1),
		Enemy2 = Point(3,1),
	}
}  

function BetaShamanAtk1a:GetTargetArea(p)
    local ret = PointList()
    for i = DIR_START, DIR_END do
        for j = 2, 8 do
			local target = p+DIR_VECTORS[i]*j
            if Board:IsValid(target) and Board:GetPawn(target) then ret:push_back(target) end
        end
    end
    return ret
end

function BetaShamanAtk1a:GetTargetScore(p1, p2)
	local ret = 0
	local direction = GetDirection(p2 - p1)
	local target = GetProjectileEnd(p1,p2,PATH_PROJECTILE) 
	if Board:IsPawnSpace(target) then
		ret = ret + 5
	elseif Board:GetTerrain(target) == TERRAIN_BUILDING	then 
		ret = ret - 5
	end		
	return ret	
end

function BetaShamanAtk1a:GetSkillEffect(p1, p2)
    local user = Board:GetPawn(p1)
    local bestScore = -100
    local bestLoc
	local p2a = (Board:GetPawn(p2):GetSpace() or 0)
	if not  p2a == 0 then
    	for _, p3 in ipairs(extract_table(_G[user:GetWeaponType(2)]:GetTargetArea(p1, p2a))) do
        	local score = _G[user:GetWeaponType(2)]:GetTargetScore(p1, p2a, p3)
        	if score > bestScore then bestScore = score bestLoc = p3 end
    	end
		return _G[user:GetWeaponType(2)]:GetSkillEffect(p1, p2a, bestLoc)
	end
end

BetaShamanAtk1b = Skill:new{ 
	Damage = 1,
	PathSize = 1,
	HitExplosion = "ExploFirefly1",
	LaunchSound = "/enemy/totem_1/attack",
	Projectile = "effects/shot_firefly1",
	MyArtillery =  "advanced/effects/shotup_totem1.png",
	ImpactSound = "/enemy/shaman_1/attack_impact",
	LaunchSound = "/enemy/shaman_1/attack_launch",
	Explosion = "",
	TipImage = {
	}
}  

function BetaShamanAtk1b:GetTargetArea(p1, p2)
    local ret = PointList()
    for i = DIR_START, DIR_END do
			local target = GetProjectileEnd(p2 ,p2 + DIR_VECTORS[i],PATH_PROJECTILE)         
			ret:push_back(target) 
    end
    return ret
end

function BetaShamanAtk1b:GetTargetScore(p1, p2, p3)
	local ret = 0
	local direction = GetDirection(p3 - p2)
	local target = GetProjectileEnd(p2,p3,PATH_PROJECTILE) 
	if Board:IsPawnSpace(target) then
		if Board:GetPawn(target):GetTeam() == TEAM_PLAYER then
			ret = ret + 5
		end
	elseif Board:GetTerrain(target) == TERRAIN_BUILDING	then 
		ret = ret + 10
	end		
	return ret	
end

function BetaShamanAtk1b:GetSkillEffect(p1, p2, p3)
	--local user = Board:GetPawn(p1)
	local ret = SkillEffect()
	--local lock = Board:GetPawn(p2) 
	local dir = GetDirection(p3 - p2)
	local target = GetProjectileEnd(p2,p3,PATH_PROJECTILE)
	local damage = SpaceDamage(target, self.Damage, dir)	
	SkillEffect["New_AddQueuedProjectile"] = function(self, origin, damage, graphics, delay) -- add our own queued artillery that can start from anywhere
    	local fx = SkillEffect()
    	fx["AddProjectile"](fx, origin, damage, graphics, delay)
    	self.q_effect:AppendAll(fx.effect)
	end
	damage.sAnimation = self.Explosion
	local damage2 = SpaceDamage(p2)
	ret:AddArtillery(damage2, self.MyArtillery)
	ret:New_AddQueuedProjectile(p2, damage, self.Projectile, 0.75)
	--user:GetWeaponType(1)
	return ret	
end

----------|||------------

BetaShamanAtk2a = BetaShamanAtk1a:new{ 
	Name = "Parasitic Spores",
	Description = "Launch a short-lived Beta Spore on target.",
	MyPawn = "BetaTotem2", 
	Damage = 3,
	Class = "Enemy",	
	MyArtillery =  "advanced/effects/shotup_totem2.png",
	ImpactSound = "/enemy/shaman_2/attack_impact",
	LaunchSound = "/enemy/shaman_2/attack_launch",
	Explosion = "",
	DualSpawn = false,
	TipImage = {
		CustomPawn = "BetaShaman2",
		Unit = Point(3,3),
		Target = Point(3,1),
		Second_Origin = Point(3,1),
		Second_Target = Point(1,1),
		Enemy = Point(1,1),
		Enemy2 = Point(3,1),
	}
}  

BetaShamanAtk2b = BetaShamanAtk1b:new{ 
	Damage = 3,
	HitExplosion = "ExploFirefly2",
	LaunchSound = "/enemy/totem_2/attack",
	Projectile = "effects/shot_firefly2",
	TipImage = {
	}
}  

BetaShamanAtkBa = BetaShamanAtk2a:new{DualSpawn = true, Class = "Enemy", Name = "Resurrecting Spores"}

BetaShamanAtkBb = BetaShamanAtk2b:new{DualSpawn = true, Class = "Enemy", Name = "Resurrecting Spores"}