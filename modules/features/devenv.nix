# https://devenv.sh/
{
  ...
}:
{
  flake.homeModules.devenv =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [ devenv ];

      # https://devenv.sh/auto-activation/
      programs.fish.interactiveShellInit = ''
        devenv hook fish | source
      '';
      programs.zsh.initContent = ''
        eval "$(devenv hook zsh)"
      '';
      programs.bash.initExtra = ''
        eval "$(devenv hook bash)"
      '';
    };
}
