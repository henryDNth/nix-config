{
  flake.modules.homeManager.extras =
    { ... }:
    {
      programs.claude-code.enable = true;
    };
}
