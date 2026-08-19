#include "..\..\script_component.hpp"

private _category = ["EJF Vehicle Jammers"];

[
	"ejfvj_classList",
	"EDITBOX",
	["Class List", "The list of classes to generate settings for. After setting this reopen the settings menu to reload settings."],
	_category,
	"",
	1,
	{
		private _curClasses = ((missionNamespace getVariable ["ejfvj_classList", ""]) splitString ",") apply { trim _x };

		private _addedClasses = [];
		private _removedClasses = [];

		if (_curClasses isEqualTo EJFVJ_curClassList) exitWith {};

		{
			private _class = _x;

			if (!(_class in EJFVJ_curClassList)) then {
				_addedClasses pushBack _class;
			};
		} forEach _curClasses;

		{
			private _class = _x;

			if (!(_class in _curClasses)) then {
				_removedClasses pushBack _class;
			};
		} forEach EJFVJ_curClassList;

		[_addedClasses, _removedClasses] call EJFVJ_fnc_createSettings;

		EJFVJ_curClassList = _curClasses;
	}
] call CBA_fnc_addSetting;

EJFVJ_curClassList = ((missionNamespace getVariable ["ejfvj_classList", ""]) splitString ",") apply { trim _x };

[EJFVJ_curClassList, []] call EJFVJ_fnc_createSettings;