{
  lib,
  pkgs,
  ...
}:

lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
  programs.mangohud = {
    enable = true;
    settings = {
      fps_limit = "60,90";
      fps_limit_method = "late";
      gpu_temp = true;
      cpu_temp = true;
      frametime = 0;
      horizontal = true;
      gpu_list = 1;
      frame_timing = 0;
      background_alpha = "0";
      winesync = true;
    };
  };

  home.activation.mangohudFlatpakCopy = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    cp -fL "$HOME/.config/MangoHud/MangoHud.conf" "$HOME/.config/MangoHud/mango.conf"
  '';
}
