::ModNormalSpeedOnPlayerTurn.MH.hook("scripts/states/tactical_state", function(q)
{
	
	//idk, might need some thought
	/*
	q.init = @(__original) { function init() 
	{
		::ModNormalSpeedOnPlayerTurn.tempSpeedSetting = ::Time.getVirtualSpeed()

	}}.init;
	*/

	//is this even necessary?
	q.onBattleEnded = @(__original) { function onBattleEnded() 
	{
		::Time.setVirtualSpeed(::Swifter.Mod.ModSettings.getSetting("CombatSpeed").getValue());
			//does that fuck with things?
		::ModNormalSpeedOnPlayerTurn.lastActorWasPlayerBool = false;
		//solve through local variable?
			//benefit: more elegant + less space/calc required
				//but im not entirely sure how availability would work
		return __original();
		

	}}.onBattleEnded;

	q.setPause = @(__original) function( _f ) {
		local wasPlayerTurnBool = (::Time.getVirtualSpeed() == 1);	//might not actually be working, but seems to do so
		::logInfo("wasPlayerTurnBool: " + wasPlayerTurnBool );
		//::logInfo("_f: " + _f);

		__original(_f);		//ngl, no clue what exactly happens in vanilla, im just throwing shit at the wall
		//::logInfo("_f: " + _f );
		if (wasPlayerTurnBool) ::Time.setVirtualSpeed(1);
	}
});