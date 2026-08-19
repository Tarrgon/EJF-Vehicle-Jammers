#include "..\..\script_component.hpp"

if (isServer) then {
	[] spawn {
		[] remoteExec ["EJFVJ_fnc_initClient", 0, true];
		[] remoteExec ["EJFVJ_fnc_initCommonEventHandlers", 0, true];
	};
};
