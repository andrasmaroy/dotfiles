_: {
  programs.mise = {
    enable = true;
    enableFishIntegration = true;

    globalConfig = {
      settings = {
        idiomatic_version_file_enable_tools = [
          "pnpm"
          "python"
          "ruby"
        ];

        python.uv_venv_auto = "create|source";
      };

      tools = {
        node = "24";
        python = "latest";
      };
    };
    mutableSettings = true;
  };
}
