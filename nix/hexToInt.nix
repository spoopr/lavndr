{
  lib,
  ...
}: let
	inherit (lib)
		strings
		lists;

in hex: let
	table = {
		"0" = 0;
		"1" = 1;
		"2" = 2;
		"3" = 3;
		"4" = 4;
		"5" = 5;
		"6" = 6;
		"7" = 7;
		"8" = 8;
		"9" = 9;
		"a" = 10;
		"b" = 11;
		"c" = 12;
		"d" = 13;
		"e" = 14;
		"f" = 15;
	};

	recurseConvert = string: if string != ""
		then string
			|> builtins.substring 0 1
			|> strings.toLower
			|> (x: [ table.${x} ])
			|> (x: x ++ (string
					|> strings.substring 1 (-1)
					|> recurseConvert
				)
			)
		else [];
		
	recurseBase = list: if list != []
		then list
			|> builtins.tail
			|> recurseBase
			|> builtins.mul 16
			|> builtins.add (
				builtins.head list
			)
		else 0;
			
in hex
	|> recurseConvert
	|> lists.reverseList
	|> recurseBase
