{ config, ... }:
{
  homebrew.casks = [ "linearmouse" ];

  # Make this a symlink so configuration can be set using the GUI
  home-manager.users.${config.system.primaryUser} =
    { config, dotfilesDir, ... }:
    {
      home.file."Library/Application Support/linearmouse/linearmouse.json".source =
        config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/${dotfilesDir}/nix/darwin/linearmouse/linearmouse.json";
    };
}
