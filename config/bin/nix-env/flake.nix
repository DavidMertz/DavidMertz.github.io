{
  description = "Commonly used dev tools";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };

      nixShellTools = with pkgs; [
        bat
        chafa
        cloc
        dust
        eza
        fastfetch
        gum
        lazygit
        links2
        lynx
        neovim
        pandoc
        speedtest-cli
        tealdeer
        toilet
      ];

      # Common CLI utilities
      cliUtils = with pkgs; [
	cloc
        curl
        fd
        git
        htop
        jq
        ripgrep
        tig
        wget
      ];

      # Development tools
      devTools = with pkgs; [
        betterleaks
        go
        graphviz
        jre
        nasm
        nodejs
        podman
        python3
        ruby
        ruff
        shellcheck
        stylua
        universal-ctags
        zig
      ];

      # All developer packages
      developerPackages = nixShellTools ++ cliUtils ++ devTools;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        name = "developer";
        packages = developerPackages;
        shellHook = ''
          name="nix-developer-env"
          export IN_NIX_DEVELOP=1
          source $HOME/bin/nix-env/bashrc
        '';
      };
    };
}
