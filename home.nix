{ pkgs, ... }:

{
  # perfil de usuario
  home.username = "miyu";
  home.homeDirectory = "/home/miyu";
  home.stateVersion = "26.05";
  
  # módulos independientes
  imports = [
    ./modulos/swayidle.nix
    ./modulos/neovim.nix
  ];

  # aplicaciones personales
  home.packages = with pkgs; [
    brave-origin
    firefox
    nautilus
    filen-desktop
    swaybg
    xwayland-satellite
    brightnessctl
    wireplumber
    glib.bin
    pavucontrol
    libnotify
    vscodium
    (import ./shell { inherit pkgs; })
  ];

  # bloqueo de pantalla
  programs.swaylock = {
    enable = true;
    package = import ./paquetes/swaylockNixos.nix { inherit pkgs; };
  };

  xdg.configFile."swaylock/config".source = ./dotfiles/swaylock/config;

  # lanzador y servicios del escritorio
  programs.fuzzel.enable = true;

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "kitty.desktop" ];
  };

  xdg.configFile."fuzzel/fuzzel.ini".source = ./dotfiles/fuzzel/fuzzel.ini;

  # notificaciones por mako
  services.mako.enable = false;

  xdg.configFile."mako/config".source = ./dotfiles/mako/config;
    

  services.polkit-gnome.enable = true;

  # niri
  xdg.configFile."niri/config.kdl".source = ./dotfiles/niri/config.kdl;

  # waybar
  programs.waybar = {
    enable = true;
    systemd.enable = false;
    systemd.targets = [ "graphical-session.target" ];
  };

  # archivos de waybar
  xdg.configFile."waybar/config".source = ./dotfiles/waybar/config.jsonc;

  xdg.configFile."waybar/style.css".source = ./dotfiles/waybar/style.css;

  # kitty
  programs.kitty = {
    enable = true;
    extraConfig = builtins.readFile ./dotfiles/kitty/kitty.conf;
  };

  # starship
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = builtins.fromTOML (
      builtins.readFile ./dotfiles/starship.toml
    );
  };

  # zsh
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
  };

  # cursor
  gtk = {
    enable = true;
    colorScheme = "dark";
    gtk4.extraConfig.gtk-interface-color-scheme = "dark";
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;

    gtk.enable = true;
    x11.enable = true;
  };

}
