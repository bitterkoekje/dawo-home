{ pkgs, ... }:

{
  networking.networkmanager.enable = true;

  environment.systemPackages = with pkgs; [
    firefox
    libreoffice
    thunderbird
    signal-desktop
    keepassxc
    vlc
    git
  ];

  system.stateVersion = "26.11";
}
