{
  description = "NixOS configuration with flakes";

  nixConfig = {
    extra-substituters = [
      "https://nix-gaming.cachix.org"
      "https://tum-dse.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4="
      "tum-dse.cachix.org-1:v67rK18oLwgO0Z4b69l30SrV1yRtqxKpiHodG4YxhNM="
    ];
  };

  # To update all inputs:
  # $ nix flake update .
  inputs = {
    #flake-utils.url = "github:numtide/flake-utils";
    flake-parts.url = "github:hercules-ci/flake-parts";
    flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";

    nixpkgs.url = "github:Nixos/nixpkgs/nixos-26.11";
    #nixpkgs.url = "github:Nixos/nixpkgs/nixos-unstable";
    #unstablepkgs.url = "/home/peter/dev/nix/nixpkgs";
    unstablepkgs.url = "github:Nixos/nixpkgs/nixos-unstable";
    # unstablepkgs.url = "github:pogobanane/nixpkgs/nixos-unstable";
    nur.url = "github:nix-community/NUR";

    lambda-pirate.url = "github:pogobanane/lambda-pirate";
    lambda-pirate.inputs.nixpkgs.follows = "nixpkgs";

    # ctile.url = "path:/home/peter/dev/tiling/gnome-ctile";
    ctile.url = "git+https://gitlab.com/pogobanane/gnome-ctile.git";
    ctile.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager/release-26.05";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nixos-hardware.url = "github:NixOS/nixos-hardware/master";

    #doom-emacs.url = "github:hlissner/doom-emacs";
    #doom-emacs.url = "github:Mic92/doom-emacs/org-msg";
    #doom-emacs.flake = false;

    sops-nix.url = "github:Mic92/sops-nix";
    sops-nix.inputs.nixpkgs.follows = "nixpkgs";

    retiolum.url = "github:Mic92/retiolum";

    # mic92-dotfiles.url = "github:pogobanane/mic92-dotfiles";
    # mic92-dotfiles.url = "git+file:///home/peter/dev/mic92-dotfiles";
    mic92-dotfiles.url = "github:mic92/dotfiles/cb42e21a9379701ea1769e26c28d103fcca55eb2"; # later verseon break compilation of my nvim
    # mic92-dotfiles.inputs.nixpkgs.follows = "nixpkgs";

    tex2nix.url = "github:Mic92/tex2nix"; # now owned by yliceee
    tex2nix.inputs.nixpkgs.follows = "nixpkgs";

    discord-tar.url = "tarball+https://discord.com/api/download?platform=linux&format=tar.gz";
    discord-tar.flake = false;

    loc-src.url = "github:cgag/loc";
    loc-src.flake = false;

    hosthog.url = "github:pogobanane/hosthog";
    # hosthog.inputs.nixpkgs.follows = "nixpkgs"; # hosthog needs to be updated to new nixpkgs

    nix-top-src.url = "github:pogobanane/nix-top/dev/owner";
    nix-top-src.flake = false;

    nix-index-database.url = "github:Mic92/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    astro-nvim.url = "github:AstroNvim/AstroNvim/49d48171c22bcc1c3e67b36930f6b9c710f0c70c"; # pin to working version
    astro-nvim.flake = false;

    wondershaper-src.url = "github:magnific0/wondershaper";
    wondershaper-src.flake = false;

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs";

    llm-agents.url = "github:numtide/llm-agents.nix";

    nono-src.url = "github:pogoba/nono";
    nono-src.flake = false;

    playpen.url = "github:pogoba/playpen";
    playpen.inputs.nixpkgs.follows = "nixpkgs";

    claude-history.url = "github:raine/claude-history";

    claude-reflect-src.url = "github:bayramannakov/claude-reflect";
    claude-reflect-src.flake = false;

    academic-research-skills-src.url = "github:Imbad0202/academic-research-skills";
    academic-research-skills-src.flake = false;

    nix-gaming.url = "github:fufexan/nix-gaming";

    ghostty.url = "github:ghostty-org/ghostty";

    noctalia = {
      url = "github:noctalia-dev/noctalia-shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-official-plugins-src.url = "github:noctalia-dev/official-plugins";
    noctalia-official-plugins-src.flake = false;
    noctalia-community-plugins-src.url = "github:noctalia-dev/community-plugins";
    noctalia-community-plugins-src.flake = false;

    # my-noctalia-plugins-src.url = "path:/home/peter/dev/github/noctalia-plugins"; # "github:Mic92/noctalia-plugins";
    my-noctalia-plugins-src.url = "github:pogoba/noctalia-plugins";
    my-noctalia-plugins-src.flake = false;


    fenix = {
      url = "github:nix-community/fenix";
      # if we follow nixpkgs, nixpkgs updates will trigger a fenixPkgs.rust-analyzer rebuild
      #inputs.nixpkgs.follows = "nixpkgs";
    };

    pyproject-nix = {
      url = "github:pyproject-nix/pyproject.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    uv2nix = {
      url = "github:pyproject-nix/uv2nix";
      inputs.pyproject-nix.follows = "pyproject-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    pyproject-build-systems = {
      url = "github:pyproject-nix/build-system-pkgs";
      inputs.pyproject-nix.follows = "pyproject-nix";
      inputs.uv2nix.follows = "uv2nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    extrasuite-src = {
      # url = "path:/home/peter/dev/github/extrasuite";
      url = "github:think41/extrasuite";
      flake = false;
    };
    googleworkspace-cli.url = "github:googleworkspace/cli";
    googleworkspace-cli.inputs.nixpkgs.follows = "nixpkgs";

    # impurity.url = "path:./modules/empty";
    # impurity.flake = false;

    claude-monitor-src.url = "github:Maciek-roboblog/Claude-Code-Usage-Monitor";
    claude-monitor-src.flake = false;

    hallucinator-src.url = "github:gianlucasb/hallucinator";
    hallucinator-src.flake = false;
  };

  outputs = {
    flake-parts,
    ...
  } @ inputs: flake-parts.lib.mkFlake
    { inherit inputs; }
    {
      imports = [
        ./flake-packages.nix
        ./flake-configurations.nix
        ./flake-devshells.nix
        ./homeManager/poba-nvim/flake-packages.nix
      ];
      systems = [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" ];
      perSystem = { inputs', ... }: {
        packages = {
        };
      };
      flake = {
        devShells.x86_64-linux = {
        };
      };
    };
}

