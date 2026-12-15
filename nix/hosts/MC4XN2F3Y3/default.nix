{ pkgs, ... }:
let
  username = "andras.maroy";
in
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  networking.hostName = "MC4XN2F3Y3";
  networking.computerName = "MC4XN2F3Y3";

  system.primaryUser = username;
  users.users.${username} = {
    home = "/Users/${username}";
  };

  home-manager = {
    extraSpecialArgs = {
      dotfilesDir = "Documents/github/dotfiles";
    };
    users.${username} = {
      imports = [
        ../../home
      ];

      programs.awscli.enable = true;
      programs.granted = {
        enable = true;
        enableFishIntegration = true;
      };
      programs.ssh.settings."*" = {
        IdentityAgent = "\"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock\"";
      };

      home.packages = with pkgs; [
        _1password-cli
        agent-browser
      ];

      home.sessionPath = [
        "$HOME/trigger-cli"
      ];
    };
  };

  homebrew.casks = [
    "1password"
    "appgate-sdp-client"
    "claude"
    "claude-code"
    "google-chrome"
    "slack"
    "tableplus"
    "zoom"
    {
      name = "zen";
      args = {
        appdir = "~/Applications";
      };
    }
  ];
}
