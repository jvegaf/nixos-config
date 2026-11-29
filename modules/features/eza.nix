{
  flake.homeModules.eza = {
    programs.eza = {
      enable = true;
      enableBashIntegration = true;
      enableZshIntegration = true;
      enableFishIntegration = true;

      extraOptions = [
        "--icons=always"
        "--color=always"
      ];
    };
  };
}
