{
  lib,
  ...
}: rec {
	hexToInt = import ./hexToInt.nix {
		inherit lib;
	};
	hexToRGB = import ./hexToRGB.nix {
		inherit hexToInt;
	};
	hexToRGBA = import ./hexToRGBA.nix{
		inherit hexToInt;
	};
}
