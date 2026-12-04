_: {
  homebrew.casks = [
    {
      name = "rectangle";
      args.appdir = "~/Applications";
    }
  ];

  system.defaults.WindowManager = {
    EnableTilingByEdgeDrag = false;
    EnableTilingOptionAccelerator = false;
    EnableTopTilingByEdgeDrag = false;
  };

  system.defaults.CustomUserPreferences."com.knollsoft.Rectangle" = {
    SUEnableAutomaticChecks = true;
    allowAnyShortcut = true;
    alternateDefaultShortcuts = true;
    footprintAnimationDurationMultiplier = 0.75;
    hideMenubarIcon = false;
    internalTilingNotified = true;
    landscapeSnapAreas = ''[2,{"action":2},5,{"compound":-3},3,{"action":16},1,{"action":15},4,{"compound":-2},7,{"compound":-4},8,{"action":14},6,{"action":13}]'';
    launchOnLogin = true;
    repeatedMaximizeRestoresPrevious = true;
    snapBeforeReachingEdges = 20;
    subsequentExecutionMode = 1;
    unsnapRestore = true;

    # Keyboard shortcuts
    # keyCode reference: https://eastmanreference.com/complete-list-of-applescript-key-codes
    # modifierFlags: 1179648 = Ctrl+Option, 1835305 = Ctrl+Option+Cmd, 786432 = Cmd+Option
    specified = {
      keyCode = 8;
      modifierFlags = 1835305;
    };
    # Size of a maximized window on a 16-inch MacBook Pro
    specifiedWidth = 1728;
    specifiedHeight = 1084;
  };
}
