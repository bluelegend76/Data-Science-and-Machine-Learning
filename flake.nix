{
  description = "Dev shell for Data-Science-and-Machine-Learning: Python, uv and make. Python packages come from uv.lock, not from Nix.";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
      forAllSystems = f:
        nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in
    {
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [
            pkgs.python313 # matches .python-version
            pkgs.uv
            pkgs.gnumake
            pkgs.git
          ];

          # Use the Python above instead of letting uv download its own,
          # which does not run on NixOS.
          env = {
            UV_PYTHON_DOWNLOADS = "never";
            UV_PYTHON_PREFERENCE = "only-system";
          };

          # Prebuilt wheels (NumPy, SciPy, ...) expect libstdc++ and zlib in
          # the usual system locations, which NixOS does not have.
          shellHook = pkgs.lib.optionalString pkgs.stdenv.isLinux ''
            export LD_LIBRARY_PATH="${pkgs.lib.makeLibraryPath [
              pkgs.stdenv.cc.cc.lib
              pkgs.zlib
            ]}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
          '';
        };
      });
    };
}
