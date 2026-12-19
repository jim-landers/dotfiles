{ ... }:
{
  flake.modules.homeManager.antigravity-cli =
    { pkgs, ... }:
    {
      home.packages = [ pkgs.unstable.antigravity-cli ];
    };

  flake.modules.homeManager.antigravity-desktop =
    { pkgs, ... }:
    {
      home.packages = with pkgs.unstable; [
        antigravity
        antigravity-hub
      ];
    };
}
