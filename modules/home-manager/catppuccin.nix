{
  flake.modules.homeManager.base = {
    # Enable the Catppuccin theme
    catppuccin = {
      # Theme every supported program automatically. Since catppuccin/nix 26.11,
      # `enable` is a global switch every port checks, and `autoEnable` turns
      # on all ports by default. Opt individual ports out with
      # `catppuccin.<port>.enable = false;`.
      enable = true;
      autoEnable = true;
      accent = "blue";
      flavor = "mocha";
    };
  };
}
