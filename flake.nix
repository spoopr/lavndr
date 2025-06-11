{
	description = "bluey colors";

	inputs = {
		nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
	};

	outputs = { nixpkgs, ... }: let
		inherit (nixpkgs) lib;
		inherit (lib) 
			attrsets
			trivial;
		inherit (import ./nix {
			inherit lib;
		})
			hexToRGB
			hexToRGBA;

		forAllSystems = let
			recurse = list: function: if (builtins.length list) == 0
				then {}
				else attrsets.recursiveUpdate 
					(list 
						|> builtins.head 
						|> function
					)
					(list
						|> builtins.tail
						|> (x: recurse 
							x
							function
						)
					);

		in recurse
			[	
				"x86_64-linux"
			];

	in {

		colors = ./colors.json 
			|> builtins.readFile 
			|> builtins.fromJSON
			|> attrsets.mapAttrs (name: hex: {
				hex = hex;
				hexNoHash = builtins.substring 1 (-1) hex;
				hexa = alpha: alpha
					|> trivial.toHexString
					|> (x: hex + x);

				rgb = hexToRGB hex;
				rgba = hexToRGBA hex;
			});

	} // (forAllSystems (system: let
		pkgs = nixpkgs.legacyPackages.${system};

	in {

		packages.${system} = rec {
			generate_readme = pkgs.python3Packages.buildPythonApplication {
				pname = "generate_readme";
				version = "0.0";

				src = ./python/generate_readme;
				
				meta.mainProgram = "main.py";
			};

			default = generate_readme;
		};

		devShells.${system}.default = pkgs.mkShell {
			buildInputs = with pkgs; [
				python3
			];
		};
	}
	));
}
