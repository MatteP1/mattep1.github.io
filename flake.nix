{
  description = "Mathias Pedersen's personal website (mattep1.github.io)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    # The Game of Life is pulled from its own repo and compiled from WAT at build time.
    # Update with: nix flake update game-of-life-wasm
    game-of-life-wasm = {
      url = "github:MatteP1/game-of-life-wasm";
      flake = false;
    };
  };

  outputs = { self, nixpkgs, game-of-life-wasm }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      packages = forAllSystems (pkgs: {
        # The deployable site: `nix build` -> ./result
        default = pkgs.stdenvNoCC.mkDerivation {
          pname = "mattep1-github-io";
          version = self.shortRev or self.dirtyShortRev or "dev";

          # Only the files that make up the site (keeps nix/CI files out of the output).
          src = pkgs.lib.fileset.toSource {
            root = ./.;
            fileset = pkgs.lib.fileset.unions [
              ./index.html
              ./.nojekyll
              ./assets
              ./game-of-life
            ];
          };

          nativeBuildInputs = [ pkgs.wabt ];

          buildPhase = ''
            runHook preBuild
            wat2wasm ${game-of-life-wasm}/gol.wat -o game-of-life/gol.wasm
            cp ${game-of-life-wasm}/gol.wat game-of-life/gol.wat
            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall
            mkdir -p $out
            cp -r . $out/
            runHook postInstall
          '';
        };

        # Build the site and serve it locally: `nix run .#serve` (optionally pass a port)
        serve = pkgs.writeShellApplication {
          name = "serve";
          runtimeInputs = [ pkgs.python3 ];
          text = ''
            port="''${1:-8000}"
            echo "Serving on http://localhost:$port"
            exec python3 -m http.server "$port" --bind 127.0.0.1 --directory ${self.packages.${pkgs.stdenv.hostPlatform.system}.default}
          '';
        };
      });

      apps = forAllSystems (pkgs: {
        serve = {
          type = "app";
          program = "${self.packages.${pkgs.stdenv.hostPlatform.system}.serve}/bin/serve";
        };
      });

      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [ pkgs.python3 pkgs.wabt ];
        };
      });
    };
}
