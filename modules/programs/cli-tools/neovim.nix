{ ... }:
{
  flake.modules.homeManager.neovim =
    { config, pkgs, ... }:
    {
      home.packages = [ pkgs.unstable.neovim ];

      xdg.configFile."nvim".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.dotfiles/.config/nvim";
    };
}
