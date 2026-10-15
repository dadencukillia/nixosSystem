{ pkgs, ... }:

{
  home.packages = with pkgs; [
    wayscriber grim slurp wl-clipboard
  ];
}
