{
  description = "VRDesktop (Wayland desktop in VR)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        packages.default = pkgs.stdenv.mkDerivation {
          pname = "vrdesktop";
          version = "git";

          src = ./.;

          nativeBuildInputs = with pkgs; [
            pkg-config
            clang
            gnumake
          ];

          buildInputs = with pkgs; [
            gcc
            pkg-config
            gtkmm3
            glibmm
            SDL2
            wayland
            openxr-loader
            libGL
            libX11
            libayatana-appindicator
            libdbusmenu
            cairo
            pangomm
            atkmm
            pango
          ];

          preBuild = ''
            makeFlagsArray+=(
              "CC=gcc"
              "CXX=g++"
              "CFLAGS=$(pkg-config --cflags wayland-client)"
              "CXXFLAGS=$(pkg-config --cflags gtkmm-3.0 sdl2 wayland-client ayatana-appindicator3-0.1 dbusmenu-glib-0.4 dbusmenu-gtk3-0.4) -pthread"
              "LIBS=$(pkg-config --libs gtkmm-3.0 sdl2 wayland-client ayatana-appindicator3-0.1 dbusmenu-glib-0.4 dbusmenu-gtk3-0.4) -lopenxr_loader -lGL -lX11 -ldl"
            )
          '';

          installPhase = ''
            runHook preInstall

            mkdir -p $out/bin
            cp vrdesktop $out/bin/

            runHook postInstall
          '';

          # Some projects need this
          # NIX_CFLAGS_COMPILE = "-O2";

          meta = with pkgs.lib; {
            description = "Render Wayland outputs in VR space";
            platforms = platforms.linux;
          };
        };

        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            gcc
            clang
            gnumake
            pkg-config

            wayland
            wayland-protocols
            libxkbcommon

            vulkan-loader
            vulkan-tools
            vulkan-headers

            openxr-loader
            openvr

            libx11
            libGL
          ];
        };
      }
    );
}
