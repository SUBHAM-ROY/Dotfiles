{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    neovim
    copilot-language-server
    # Snacks.image: typeset LaTeX and convert the resulting PDFs to images.
    tectonic
    ghostscript
  ];

  home.file.".config/nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/nix/home-manager/neovim/config";
}
