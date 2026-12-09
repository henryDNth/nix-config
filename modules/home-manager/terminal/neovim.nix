{
  flake.modules.homeManager.base =
    { pkgs, config, ... }:
    {
      # Opted out of catppuccin theming for neovim (autoEnable would turn it on)
      catppuccin.nvim.enable = false;

      programs.neovim = {
        enable = true;

        plugins = with pkgs.vimPlugins; [
          vim-surround
          substitute-nvim
        ];

        vimAlias = true;
        viAlias = true;
        vimdiffAlias = true;
        defaultEditor = true;
      };

      home.packages = with pkgs; [
        vimgolf
      ];
    };
}
