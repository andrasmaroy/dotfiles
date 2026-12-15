_:
let
  c = import ./base16-tomorrow-night-eighties.nix;
in
{
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;
    defaultCommand = "fd --type f";
    fileWidget.command = "fd --hidden --follow --exclude .git . \"$1\"";
    changeDirWidget.command = "fd --type d --hidden --follow --exclude .git . \"$1\"";
    # Disable history widget in favor of atuin
    historyWidget.command = "";

    # Tomorrow Night Eighties
    colors = {
      fg = "${c.base05}:regular";
      "fg+" = "${c.base05}:regular";
      bg = c.base00;
      "bg+" = c.base02;
      hl = c.base0E;
      "hl+" = c.base0E;
      info = c.base03;
      marker = c.base0A;
      prompt = c.base0B;
      spinner = c.base0C;
      pointer = c.base0D;
      header = c.base0D;
      gutter = c.base00;
      border = c.base02;
      scrollbar = c.base03;
      preview-scrollbar = c.base03;
      preview-label = c.base0D;
      label = c.base09;
      query = "${c.base05}:regular";
      preview-border = c.base02;
      separator = c.base02;
    };
  };
}
