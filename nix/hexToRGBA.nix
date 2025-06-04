{
  hexToInt,
  ...
}: hex: let
	r = hex
		|> builtins.substring 1 2
		|> hexToInt
		|> builtins.toString;
	g = hex
		|> builtins.substring 3 2
		|> hexToInt
		|> builtins.toString;
	b = hex
		|> builtins.substring 5 2
		|> hexToInt
		|> builtins.toString;

in a: "rgba(${r}, ${g}, ${b}, ${a})"
