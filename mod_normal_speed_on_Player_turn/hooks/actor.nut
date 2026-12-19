::ModNormalSpeedOnPlayerTurn.MH.hookTree("scripts/entity/tactical/actor", function(q)
{
	q.onTurnStart =  @(__original) { function onTurnStart()
	{
		::logInfo("speed: " + ::Time.getVirtualSpeed())
		::logInfo("getSetting: " + ::Swifter.Mod.ModSettings.getSetting("CombatSpeed"));
		::logInfo("Turn Start");
		::logInfo("IsControlledByPlayer: " + this.m.IsControlledByPlayer)
		::logInfo("::ModNormalSpeedOnPlayerTurn.lastActorWasPlayerBool " + ::ModNormalSpeedOnPlayerTurn.lastActorWasPlayerBool)
		if (this.m.IsControlledByPlayer != ::ModNormalSpeedOnPlayerTurn.lastActorWasPlayerBool) {
			if (this.m.IsControlledByPlayer){
				::logInfo("setting speed to 1");
				::Time.setVirtualSpeed(1);
				::logInfo("get speed: " + ::Time.getVirtualSpeed());
				::logInfo("getSetting: " + ::Swifter.Mod.ModSettings.getSetting("CombatSpeed"));
			}
			else {
				::logInfo("setting speed to setting");
				::logInfo("getSetting: " + ::Swifter.Mod.ModSettings.getSetting("CombatSpeed")); //seems to work differently from what I expected
				//::logInfo(".get(value): " + ::Swifter.Mod.ModSettings.getSetting("CombatSpeed").get("Value"));
				::logInfo(".Value: " + ::Swifter.Mod.ModSettings.getSetting("CombatSpeed").Value);
				//::logInfo(".[Value]: " + ::Swifter.Mod.ModSettings.getSetting("CombatSpeed")["Value"]);
				//::Swifter.Mod.ModSettings.getSetting("CombatSpeed").set(4);
				::Time.setVirtualSpeed(::Swifter.Mod.ModSettings.getSetting("CombatSpeed").Value);
				::logInfo("get speed: " + ::Time.getVirtualSpeed());
				::logInfo("getSetting: " + ::Swifter.Mod.ModSettings.getSetting("CombatSpeed"));
			}

			::ModNormalSpeedOnPlayerTurn.lastActorWasPlayerBool = this.m.IsControlledByPlayer; 
		}

		
		return __original();

	}}.onTurnStart;


	q.onTurnResumed =  @(__original) { function onTurnResumed()
	{
		if (this.m.IsControlledByPlayer != ::ModNormalSpeedOnPlayerTurn.lastActorWasPlayerBool) {
			if (this.m.IsControlledByPlayer ){
				
				::Time.setVirtualSpeed(1);
			}
			else {
				::Time.setVirtualSpeed(::Swifter.Mod.ModSettings.getSetting("CombatSpeed"));
			}

			::ModNormalSpeedOnPlayerTurn.lastActorWasPlayerBool = this.m.IsControlledByPlayer; 
		}

		
		return __original();

	}}.onTurnResumed;
	
	
});