{
  description = "Penjadual Servis Kenderaan Pintar";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};

      # Menggunakan fungsi pembantu untuk membina projek Haskell dari fail .cabal
      # Menterjemah projek Cabal kepada pakej Nix
      #haskellPackages = pkgs.haskellPackages;
      #servisSchedulerPkg = haskellPackages.callCabal2nix "servis-scheduler" ./. { };
      #
      # Kita gunakan override untuk memasukkan dependensi sistem ke dalam persekitaran binaan Haskell
      haskellPackages = pkgs.haskellPackages.override {
        overrides = hfinal: hprev: {

          #servis-scheduler = hfinal.callCabal2nix "servis-scheduler" ./. {
          #  # Menyediakan dependensi sistem kepada binding Haskell
          #  gtk3 = pkgs.gtk3;
          #  glib = pkgs.glib;
          #  cairo = pkgs.cairo;
          #};

          /*servis-scheduler = pkgs.haskell.lib.overrideCabal (hfinal.callCabal2nix "servis-scheduler" ./. { }) (drv: {
            # Gunakan extraLibraries untuk dependensi sistem (C libraries)
            extraLibraries = (drv.extraLibraries or []) ++ [
              pkgs.gtk3
              pkgs.glib
              pkgs.cairo
              pkgs.gobject-introspection
            ];
            # Gunakan setupHaskellDepends untuk memastikan pkg-config dapat dikesan
            nativeBuildInputs = (drv.nativeBuildInputs or []) ++ [
              pkgs.pkg-config
              pkgs.gobject-introspection
            ];
          });*/




          servis-scheduler =
            let
              # Petakan dependensi secara eksplisit kepada hfinal (pakej Haskell)
              # Ini memastikan callCabal2nix memuatkan gi-gtk3 dan haskell-gi-base ke dalam package-db GHC
              drv = hfinal.callCabal2nix "servis-scheduler" ./. {
                gi-gtk3 = hfinal.gi-gtk3;
                haskell-gi-base = hfinal.haskell-gi-base;
              };
            in
            # 2. Masukkan sistem dependensi khusus untuk servis-scheduler
            pkgs.haskell.lib.addBuildTools
              (pkgs.haskell.lib.addExtraLibraries drv [
                pkgs.gtk3
                pkgs.glib
                pkgs.cairo
              ])
              [
                pkgs.pkg-config
                pkgs.gobject-introspection
              ];




        };
      };

    in
    {
      # Sekarang 'nix build' akan menggunakan ini
      # Mengeksport pakej supaya boleh dipanggil oleh flake lain
      #packages.${system}.default = servisSchedulerPkg;
      packages.${system}.default = haskellPackages.servis-scheduler;

      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          ghc
          cabal-install
          haskell-language-server
          pkg-config
          gobject-introspection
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
