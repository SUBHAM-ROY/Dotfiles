{
  pkgs,
  lib,
  config,
  ...
}:

{
  imports = [
    ./fish/fish.nix
    ./fastfetch/fastfetch.nix
    ./kitty/kitty.nix
    ./tmux/tmux.nix
    ./ripgrep/ripgrep.nix
    ./fzf/fzf.nix
    ./direnv/direnv.nix
    ./lazygit/lazygit.nix
    ./yazi/yazi.nix
    ./btop/btop.nix
    ./mangohud/mangohud.nix
    ./neovim/neovim.nix
    ./aerospace/aerospace.nix
    ./aria2/aria2.nix
    ./kde/kde.nix
    ./packages/devtools.nix
    ./packages/utils.nix
    ./packages/misc.nix
    ./haruna/haruna.nix
    ./mpv/mpv.nix
    ./yt-dlp/yt-dlp.nix
    ./beets/beets.nix
    ./opencode/opencode.nix
  ];

  # Home Manager needs a bit of information about you and the paths it should
  # manage. Username + home directory are platform-dependent so we derive them
  # from pkgs.stdenv at build time instead of hardcoding.
  home.username = if pkgs.stdenv.hostPlatform.isLinux then "sroy" else "subham.roy";
  home.homeDirectory = if pkgs.stdenv.hostPlatform.isLinux then "/home/sroy" else "/Users/subham.roy";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "25.11"; # Please read the comment before changing.

  home.sessionVariables = {
    NH_FLAKE = "${config.home.homeDirectory}/dotfiles/nix";
  };

  home.sessionPath = [
    "$HOME/.nix-profile/bin"
    "/nix/var/nix/profiles/default/bin"
  ];

  # Disable news
  news.display = "silent";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # This generates ~/.config/nix/nix.conf, which overrides /etc/nix/nix.conf.
  nix.package = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin pkgs.nix;
  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    warn-dirty = false;
  };

  programs.zoxide = {
    enable = true;
  };

  programs.nh = {
    enable = true;
    clean = lib.mkIf pkgs.stdenv.hostPlatform.isDarwin {
      enable = true;
      extraArgs = [
        "--keep-since"
        "14d"
      ];
    };
  };
}
