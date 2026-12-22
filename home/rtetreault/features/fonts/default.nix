{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  fonts.fontconfig.enable = true;
  home.packages = with pkgs; [
    carlito
    caladea
    liberation_ttf
    font-awesome
    nerd-fonts.symbols-only # Mostly used for fancy terminal prompt
  ];
}