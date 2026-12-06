{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.dex.element;
  inherit (lib.options) mkEnableOption;
  inherit (lib) mkIf;
in
{
  options.dex.element = {
    enable = mkEnableOption "Enable Element Desktop";

  };

  config = mkIf cfg.enable {
    programs.element-desktop = {
      enable = true;
    };
  };
}
