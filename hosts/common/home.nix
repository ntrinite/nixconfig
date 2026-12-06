# Shared home-manager baseline applied to the user on every host ( via home-manager.sharedModules)
# in hosts/commmon/nixos.nix
#
{ pkgs, config, ... }:
let
  vscode_version = (pkgs.forVSCodeVersion config.dex.vscode.package.version);
in
{
  programs.home-manager.enable = true;

  dex = {
    terminator.enable = true;
    vscode = {
      enable = true;
      extraExtensions = with vscode_version.vscode-marketplace; [
        james-yu.latex-workshop
        charliermarsh.ruff
      ];
      extraSettings = {
        "protobuf.formatOnSave" = true;
        "protobuf.clangFormat.enabled" = true;
      };
    };
    direnv.enable = true;
    vim.enable = true;
    pokefetch.enable = true;
    element.enable = true;
  };

  home = {
    packages = with pkgs; [
      htop
      nil # nix language server
      nixfmt # nix formatter
      mcap-cli
      vlc
      tree
      ffmpeg
      curl
      jq
      spotify
      obsidian
      obs-studio
    ];
    sessionVariables = {
      EDITOR = "vim";
    };
    shellAliases = {
      cdgit = "cd ~/git";
      gs = "git status";
      l = "ls";
      la = "ls -a";
      ll = "ls -l";
      lla = "ls -la";
      submod = "git submodule update --init --recursive";
      cdnix = "cd ~/.nix-cfg";
      codenix = "code ~/.nix-cfg";
    };
  };

  news.display = "silent";
}
