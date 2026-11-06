{ pkgs, ... }:

{
  users.users.steve.packages = with pkgs; [
    vivaldi
    vscodium
    git
  ];
}
