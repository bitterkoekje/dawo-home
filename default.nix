{ pkgs, ... }:

{
  networking.networkmanager.enable = true;

  services.xserver.enable = true;
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  users.users.edwin = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = "changeme";
  };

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
