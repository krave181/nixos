{ config, pkgs, ... }: {
  programs.dconf.profiles.user.databases = [
   {
     settings = {
       "org/gnome/desktop/screensaver" = {
         lock-enabled = false;
       };
       "org/gnome/desktop/session" = {
         idle-delay = "0";
       };
       "org/gnome/settings-daemon/plugins/power" = {
         sleep-inactive-ac-type = "nothing";
         sleep-inactive-battery-tyoe = "nothing";
       };
     };
    }
  ];
}
