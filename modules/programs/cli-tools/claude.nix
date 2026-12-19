{ ... }:
{
  flake.modules.homeManager.claude =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.unstable.claude-code ];
    };
}
