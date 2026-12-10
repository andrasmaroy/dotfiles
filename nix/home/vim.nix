{
  config,
  lib,
  pkgs,
  dotfilesDir,
  ...
}:
let
  inherit (import ./lib.nix { inherit config dotfilesDir; }) link;

  tomorrowNightEightiesVim = pkgs.fetchFromGitHub {
    owner = "chriskempson";
    repo = "tomorrow-theme";
    rev = "ccf6666d888198d341b26b3a99d0bc96500ad503";
    hash = "sha256-G9NOFKP9GX8lKIoHVska6xAY9AKKMenZuVkx0YgfQyA=";
  };
  tomorrowColorscheme = pkgs.runCommand "vim-colors-tomorrow-night-eighties" { } ''
    mkdir -p $out/colors
    cp ${tomorrowNightEightiesVim}/vim/colors/Tomorrow-Night-Eighties.vim $out/colors/Tomorrow-Night-Eighties.vim
  '';

  taskpaper-vim = pkgs.vimUtils.buildVimPlugin {
    pname = "taskpaper-vim";
    version = "2df291f";
    src = pkgs.fetchFromGitHub {
      owner = "davidoc";
      repo = "taskpaper.vim";
      rev = "2df291f7f40ef049d0a60151c66f11fa21b01e1c";
      hash = "sha256-SxtDUOpHk7VsCrG7ih2E0XwD3Q6YuCtxaykeVfZtmcU=";
    };
  };

  vimPack = pkgs.vimUtils.packDir {
    nix = {
      start =
        (with pkgs.vimPlugins; [
          ale
          copilot-vim
          fzf-vim
          goyo-vim
          typescript-vim
          undotree
          vim-airline-themes
          vim-commentary
          vim-fugitive
          vim-gitgutter
          vim-indexed-search
          vim-polyglot
          vim-python-pep8-indent
          vim-surround
          vim-terraform
          YouCompleteMe
        ])
        ++ [
          tomorrowColorscheme
          taskpaper-vim
        ];
      opt = with pkgs.vimPlugins; [ vim-airline ];
    };
  };
in
{
  home.packages = [
    (pkgs.vim-full.override {
      darwinSupport = true;
      guiSupport = false;
    })
  ];

  xdg.configFile = {
    "vim/vimrc".source = link "config/vim/vimrc";
    "ctags/default.ctags".source = link "config/vim/ctags";

    "vim/pack".source = "${vimPack}/pack";
  };

  home.activation.vimDirs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p $VERBOSE_ARG ${config.xdg.stateHome}/vim/{backup,swap,undo}
    run chmod 700 $VERBOSE_ARG ${config.xdg.stateHome}/vim ${config.xdg.stateHome}/vim/{backup,swap,undo}
  '';
}
