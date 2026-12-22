{
  description = "Mathias Pedersen's personal website and CV (mattep1.github.io)";

  # Include the game-of-life submodule in the flake source (needs Nix >= 2.27).
  inputs.self.submodules = true;
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      # TeX Live with exactly what _cv/cv.tex needs.
      texFor = pkgs: pkgs.texliveBasic.withPackages (ps: with ps; [
        latexmk luatexbase fontspec needspace
        # altacv.cls dependencies
        extsizes xmpincl accsupp fontawesome5 koma-script xstring iftex everyshi
        ragged2e enumitem dashrule ifmtarg changepage tcolorbox tikzfill pgf environ
        trimspaces adjustbox collectbox multirow tools paracol etoolbox xcolor hyperref pdfx
        # fonts matching the website
        inter crimsonpro jetbrainsmono-otf
      ]);

      latexmkCmd = "latexmk -g -lualatex -interaction=nonstopmode -halt-on-error cv.tex";
    in
    {
      packages = forAllSystems (pkgs:
        let
          tex = texFor pkgs;
          lib = pkgs.lib;
        in
        rec {
          # The CV as a PDF: `nix build .#cv`
          cv = pkgs.stdenvNoCC.mkDerivation {
            name = "cv.pdf";
            src = lib.fileset.toSource {
              root = ./.;
              fileset = lib.fileset.unions [ ./_cv/cv.tex ./_cv/altacv.cls ./assets/img/profile.jpg ];
            };
            nativeBuildInputs = [ tex ];
            buildPhase = ''
              export HOME=$TMPDIR TEXMFVAR=$TMPDIR/texmf-var
              cd _cv && ${latexmkCmd}
            '';
            installPhase = "cp cv.pdf $out";
          };

          # The whole site, with a freshly built CV: `nix build` -> ./result
          # This is what a GitHub Actions workflow would deploy (see TODO.md).
          site = pkgs.stdenvNoCC.mkDerivation {
            name = "mattep1-github-io";
            src = lib.fileset.toSource {
              root = ./.;
              fileset = lib.fileset.difference ./. (lib.fileset.unions [
                ./flake.nix ./flake.lock ./_cv (lib.fileset.maybeMissing ./result)
              ]);
            };
            nativeBuildInputs = [ pkgs.jekyll ];
            LC_ALL = "C.UTF-8";
            buildPhase = ''
              cp ${cv} cv.pdf
              jekyll build --destination $out
            '';
            dontInstall = true;
          };

          default = site;
        });

      apps = forAllSystems (pkgs:
        let
          tex = texFor pkgs;
          app = name: runtimeInputs: text: {
            type = "app";
            program = pkgs.lib.getExe (pkgs.writeShellApplication { inherit name runtimeInputs text; });
          };
          inRepoRoot = ''
            if [ ! -f _config.yml ]; then echo "Run this from the repository root." >&2; exit 1; fi
          '';
        in
        {
          # Live preview of the working tree with auto-rebuild: `nix run .#serve`
          serve = app "serve" [ pkgs.jekyll ] ''
            ${inRepoRoot}
            export LC_ALL=C.UTF-8
            exec jekyll serve --livereload "$@"
          '';

          # Rebuild the CV in place and update ./cv.pdf (commit it afterwards): `nix run .#cv`
          cv = app "cv" [ tex ] ''
            ${inRepoRoot}
            (cd _cv && ${latexmkCmd})
            cp _cv/cv.pdf cv.pdf
            echo "Updated cv.pdf"
          '';

          default = self.apps.${pkgs.stdenv.hostPlatform.system}.serve;
        });

      # `nix develop`: shell with Jekyll and the CV's TeX environment.
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell { packages = [ pkgs.jekyll (texFor pkgs) ]; };
      });

      # `nix flake check` builds the site (and with it the CV).
      checks = forAllSystems (pkgs: { site = self.packages.${pkgs.stdenv.hostPlatform.system}.site; });
    };
}
