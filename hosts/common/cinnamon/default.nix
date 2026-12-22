{
  inputs,
  outputs,
  lib,
  config,
  pkgs,
  ...
}: {
  # Enable the X11 windowing system (for when I want to boot in Cinnamon X11 session)
  # It is also necessary for lightdm to work
  services.xserver.enable = true;

  # Enable the Cinnamon Desktop Environment.
  services.xserver.displayManager.lightdm.enable = true;
  
  # Set the default session to wayland
  # services.displayManager.defaultSession = "cinnamon-wayland"; # Doing it this way didn't work
  services.xserver.displayManager.lightdm.extraSeatDefaults = ''
    user-session=cinnamon-wayland
  '';
  
  services.desktopManager.cinnamon.enable = true;

  # If in wayland, I have application that cannot open, I might need to activate this
  # This option allow apps build for X11 to be open on Wayland
  # programs.xwayland.enable = true;
  
  /*
  # These where attempt to persist the directory where the last selected session is saved for each user
  # This was done with the hope that lightdm will automatically select the last used session, but didn't work
  environment.persistence."/persistent" = {
    directories = [
      # "/var/cache/lightdm/dmrc"
      # { directory = "/var/cache/lightdm"; group = "lightdm"; mode = "u=rwx,g=x,o=x"; }
    ];
  };
  */
}