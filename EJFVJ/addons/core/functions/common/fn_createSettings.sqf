#include "..\..\script_component.hpp"

params ["_addedClasses", "_removedClasses"];

INFO("Generating settings...");

{
	private _class = _x;

	private _displayName = getText (configFile >> "CfgVehicles" >> _class >> "displayName");

	private _category = ["EJF Vehicle Jammers", _displayName];

	[
		format ["ejfvj_%1_priority", _class],
		"SLIDER",
		[format ["%1 Priority", _displayName], format ["The priority of the jammer on %1. Vehicles can only have one jammer. In the event of a conflict, the jammer with the higher priority is added. Otherwise, the first found.", _displayName]],
		_category,
		[0, 100, 0, 0],
		1
	] call CBA_fnc_addSetting;

	[
		format ["ejfvj_%1_detectionRange", _class],
		"SLIDER",
		[format ["%1 Detection Range (m)", _displayName], format ["Detection radius for %1. Drones entering this range will notify the jammer owner of an approaching drone.", _displayName]],
		_category,
		[0, 5000, 1500, 0],
		1
	] call CBA_fnc_addSetting;

	[
		format ["ejfvj_%1_outerRange", _class],
		"SLIDER",
		[format ["%1 Outer Range (m)", _displayName], format ["Outer radius for %1. Degraded drone link with film grain feedback inside this radius.", _displayName]],
		_category,
		[0, 5000, 1000, 0],
		1
	] call CBA_fnc_addSetting;

	[
		format ["ejfvj_%1_innerRange", _class],
		"SLIDER",
		[format ["%1 Inner Range (m)", _displayName], format ["Inner radius for %1. Drones inside this radius lose the ability to be controlled.", _displayName]],
		_category,
		[0, 5000, 500, 0],
		1
	] call CBA_fnc_addSetting;

	[
		format ["ejfvj_%1_hullDamageDisable", _class],
		"SLIDER",
		[format ["%1 Hull Damage Disable", _displayName], format ["The amount of damage needed to disable the jammer on %1.", _displayName]],
		_category,
		[0, 1, 0.7, 2, true],
		1
	] call CBA_fnc_addSetting;
} forEach _addedClasses;

{
	private _class = _x;

	{
		private _varName = _x;
		missionNamespace setVariable [_varName, nil];
		cba_settings_default setVariable [_varName, nil];

		private _index = cba_settings_allSettings findIf { _varName isEqualTo _x };

		if (_index != -1) then {
			cba_settings_allSettings deleteAt _index;
		};
	} forEach [format ["ejfvj_%1_detectionRange", _class], format ["ejfvj_%1_outerRange", _class], format ["ejfvj_%1_innerRange", _class]];
} forEach _removedClasses;