_:
let
  c = import ./base16-tomorrow-night-eighties.nix;
in
{
  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    flags = [
      "--disable-up-arrow"
    ];
    settings = {
      enter_accept = true;
      inline_height = 14;
      style = "compact";
      workspaces = true;
      search.filters = [
        "workspace"
        "directory"
        "session"
        "host"
        "global"
      ];
      theme.name = "Tomorrow-Night-Eighties";
    };
    themes = {
      Tomorrow-Night-Eighties = {
        theme.name = "Tomorrow-Night-Eighties";
        colors = {
          AlertInfo = c.base0D;
          AlertWarn = c.base0A;
          AlertError = c.base08;
          Annotation = c.base03;
          Base = c.base05;
          Guidance = c.base0B;
          Important = c.base09;
          Title = c.base0E;
          Muted = c.base03;
          SyntaxCommand = c.base0D;
          SyntaxFlag = c.base0E;
          SyntaxString = c.base0B;
          SyntaxVariable = c.base08;
          SyntaxOperator = c.base0C;
          SyntaxComment = c.base03;
        };
      };
    };
  };
}
