#include "..\..\script_component.hpp"

INFO("addJammer called...");

if (!isServer) exitWith {};

params [["_jammer", objNull, [[], objNull]], ["_innerRange", -1, [0]], ["_outerRange", -1, [0]], ["_detectionRange", -1, [0]], ["_enabled", true, [true]], ["_hullDamageDisable", 0.7, [0]]];

if (_uid isEqualTo -1) exitWith {
	ERROR("Attempted to call addJammer without a netId.");
};

INFO("Adding jammer...");

private _jammerData = [_jammer, _innerRange, _outerRange, _detectionRange, _enabled] call EJF_fnc_addJammer;

_jammer setVariable [format ["EJFVJ_hullDamageDisable_%1", (_jammerData get "id")], _hullDamageDisable, true];