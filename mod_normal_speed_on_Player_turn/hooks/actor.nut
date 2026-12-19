::ModNormalSpeedOnPlayerTurn.MH.hookTree("scripts/entity/tactical/actor", function(q)
{
	q.onTurnStart =  @(__original) { function onTurnStart()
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
	
	//onBattleStart? onBattleEnd?
	//onSpeedsettingchange
		//how does it work? use the mods system instead?


});