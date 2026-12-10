{
  description = "Late Imperial China Term Paper";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    mk-script.url = "github:givikuna/nix-mkScript";
  };

  outputs =
    {
      self,
      nixpkgs,
      mk-script,
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      mkScript = mk-script.lib.mkScript pkgs { };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          marp-cli
          elvish

          (mkScript "mkMarp" "scripts/mkMarp.elv")
          (mkScript "openSlides" "scripts/openSlides.elv")
          (mkScript "pmk" "scripts/pmk.elv")
        ];
      };
    };
}
