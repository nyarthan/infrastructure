{ inputs, ... }:
{
  imports = [
    inputs.devshell.flakeModule
    inputs.lefthook-config.flakeModule
  ];

  perSystem =
    { pkgs, ... }:
    {
      lefthook-config = {
        tool.nixfmt.enable = true;
        tool.yamlfmt.enable = true;
      };

      devshells.default = {
        packages = [
          pkgs.lefthook
        ];

        devshell.startup.initLefthook.text = ''
          lefthook install
        '';

        devshell.motd = "";
      };
    };
}
