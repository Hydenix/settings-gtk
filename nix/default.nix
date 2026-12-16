{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules.default = self.modules.homeManager.settings-gtk;
  };
}