#include "..\..\script_component.hpp"

INFO("Initializing common event handlers");

["AllVehicles", "InitPost", {
	params ["_vehicle"];
	if (local _vehicle) then {
		private _highestPriority = -1;
		private _highestPriorityClass = "";
		{
			private _class = _x;
			if (_vehicle isKindOf _class) exitWith {
				private _priority = missionNamespace getVariable [(format ["ejfvj_%1_priority", _class]), -1];

				if (_priority > _highestPriority) then {
					_highestPriority = _priority;
					_highestPriorityClass = _class;
				};
			};
		} forEach EJFVJ_curClassList;

		if (_highestPriorityClass isNotEqualTo "") then {
			private _innerRange = missionNamespace getVariable [(format ["ejfvj_%1_innerRange", _highestPriorityClass]), 0];
			private _outerRange = missionNamespace getVariable [(format ["ejfvj_%1_outerRange", _highestPriorityClass]), 0];
			private _detectionRange = missionNamespace getVariable [(format ["ejfvj_%1_detectionRange", _highestPriorityClass]), 0];
			private _damageThreshold = missionNamespace getVariable [(format ["ejfvj_%1_hullDamageDisable", _highestPriorityClass]), 2];

			[_vehicle, _innerRange, _outerRange, _detectionRange, true, _damageThreshold] remoteExecCall ["EJFVJ_fnc_addJammer", 2];
		};
	};
}, true, [], true] call CBA_fnc_addClassEventHandler;

["AllVehicles", "Deleted", {
	params ["_vehicle"];
	if (local _vehicle) then {
		private _jammerIds = _vehicle getVariable ["EJF_jammerIds", []];
		{
			_x remoteExecCall ["EJF_fnc_removeJammer", 2];
		} forEach _jammerIds;
	};
}, true, [], true] call CBA_fnc_addClassEventHandler;

["AllVehicles", "Dammaged", {
	params ["_vehicle", "_hitSelection", "_damage", "_hitPartIndex", "_hitPoint", "_shooter", "_projectile"];
	if (local _vehicle) then {
		if (_hitPoint isEqualTo "hithull") then {
			private _jammerIds = _vehicle getVariable ["EJF_jammerIds", []];
			{
				private _jammerId = _x;

				private _damageThreshold = _vehicle getVariable [format ["EJFVJ_hullDamageDisable_%1", _jammerId], 0.7];

				if (_damage >= _damageThreshold) then {
					{
						[_jammerId, false, "hullDamage"] call EJF_fnc_setJammerEnabled;
					} forEach _jammerIds;
				} else {
					{
						private _jammerData = _jammerId call EJF_fnc_getJammerData;

						if ((_jammerData getOrDefault ["disableReason", ""]) isEqualTo "hullDamage") then {
							[_jammerId, true] call EJF_fnc_setJammerEnabled;
						};
					} forEach _jammerIds;
				};
			} forEach _jammerIds;
		};
	};
}, true, [], true] call CBA_fnc_addClassEventHandler;