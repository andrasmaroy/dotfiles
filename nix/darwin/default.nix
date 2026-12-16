{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  nix.package = pkgs.lix;

  nix.channel.enable = false;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    use-xdg-base-directories = true;
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
  };

  system.stateVersion = 7;

  environment.shells = [
    pkgs.bash
    pkgs.fish
  ];

  programs.bash.enable = true;
  programs.fish.enable = true;

  fonts.packages = [ (import ../pkgs { inherit pkgs; }).menlo-nerd-font ];

  imports = [
    ./settings.nix
    ./homebrew.nix
    ./rectangle.nix
    ./linearmouse
    ./rex.nix
  ];
}
