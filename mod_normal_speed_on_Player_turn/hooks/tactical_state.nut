::ModNormalSpeedOnPlayerTurn.MH.hook("scripts/states/tactical_state", function(q)
{
	//perhaps the strange speed at battle-start comes from aborting battle
	//so... we would need to have a case for that.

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

	q.setPause = @(__original) {function setPause( _f ) {
		local wasPlayerTurnBool = (::Time.getVirtualSpeed() == 1);	
		
		

		__original(_f);		//ngl, no clue what exactly happens in vanilla, im just throwing shit at the wall
		
		if (wasPlayerTurnBool) ::Time.setVirtualSpeed(1);
	}}.setPause;


	q.onInit = @(__original) {function onInit() {
		::ModNormalSpeedOnPlayerTurn.lastActorWasPlayerBool = false;	//a local would be cool, me thinks
		__original();				//then again, im too lazy to figure that shit out
	}}.onInit;
	
});