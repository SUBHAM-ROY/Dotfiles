{ pkgs, lib, ... }:

{
  home.packages =
    with pkgs;
    [
      # LSPs
      nixd
      pyright
      markdown-oxide

      # Formatters / Linters
      nixfmt
      stylua
      ruff
      markdownlint-cli2
      tree-sitter

      # Languages / Toolchains
      # For Rust, use direnv with cargo, rustc, rustfmt, rust-analyzer inside the Rust project folder
      uv
      nodejs
    ]
    ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
      # Linux-only (Darwin uses kqueue natively for LSP file watching)
      inotify-tools
    ];
}
