{ config, ... }:
let
  user = config.system.primaryUser;
in
{
  homebrew.casks = [
    {
      name = "rex-app";
      args = {
        appdir = "~/Applications";
      };
    }
  ];
  system.defaults.CustomUserPreferences."com.superlogical.rex" = {
    "Workspace.terminalStartupCommand" =
      "/run/current-system/sw${config.programs.fish.package.shellPath}";
  };

  home-manager.users.${user}.xdg.configFile."rex/init.lua".text = ''
    rex.bind("alt+h", "pane.focus.left")
    rex.bind("alt+j", "pane.focus.down")
    rex.bind("alt+k", "pane.focus.up")
    rex.bind("alt+l", "pane.focus.right")
  '';
}
