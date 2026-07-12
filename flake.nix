{
  description = "Persekitaran pembangunan Haskell dengan sokongan TUI dan GUI GTK";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          ghc
          cabal-install
          haskell-language-server
          # Dependensi sistem untuk GUI GTK
          pkg-config
          gobject-introspection    # <-- Tambah ini untuk haskell-gi
          gtk3
          glib
          cairo
        ];

        shellHook = ''
          echo "=== Engine Pembangunan TUI & GUI Haskell Aktif ==="
        '';
      };
    };
}
