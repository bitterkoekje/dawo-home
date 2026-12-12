{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    firefox
    libreoffice
    thunderbird
    vlc
    keepassxc
    signal-desktop
    git
    wget
    curl
  ];

  networking.hostName = "hp-probook-g6";
}
