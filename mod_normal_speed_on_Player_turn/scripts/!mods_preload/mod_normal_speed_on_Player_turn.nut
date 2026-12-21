::ModNormalSpeedOnPlayerTurn <- {
	ID = "mod_normal_speed_on_Player_turn",
	Name = "ModNormalSpeedOnPlayerTurn",
	Version = "1.0.0",
	// Modern Hooks Object
	MH = null,
	// MSU Object
	Mod = null,
	lastActorWasPlayerBool = false,
}


// Instantiate the Modern Hooks object, add MSU as a requirement, and queue after MSU
// https://bbmodding.enduriel.com/docs/modern-hooks/mod-object/
::ModNormalSpeedOnPlayerTurn.MH = ::Hooks.register(::ModNormalSpeedOnPlayerTurn.ID, ::ModNormalSpeedOnPlayerTurn.Version, ::ModNormalSpeedOnPlayerTurn.Name);
::ModNormalSpeedOnPlayerTurn.MH.require("mod_msu", "mod_swifter");
::ModNormalSpeedOnPlayerTurn.MH.queue(">mod_msu", ">mod_swifter", function(){
	// Instantiate the MSU Object
	// https://github.com/MSUTeam/MSU/wiki/Mod
	::ModNormalSpeedOnPlayerTurn.Mod = ::MSU.Class.Mod(::ModNormalSpeedOnPlayerTurn.ID, ::ModNormalSpeedOnPlayerTurn.Version, ::ModNormalSpeedOnPlayerTurn.Name);

	// Includes the 'load' file of your private folder
	// Within this file, you can execute things or load more files (such as hooks)
	// as to better organise your mod, not clutter this file, and load things in order
	::include("mod_normal_speed_on_Player_turn/load.nut")
}, ::Hooks.QueueBucket.Late);