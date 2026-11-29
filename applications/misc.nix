{ pkgs, ... }: {

  programs = {
    tmux.enable = true;
  };

  environment.systemPackages = with pkgs; [
    busybox # for common useful tools like nslookup and so on

    keepassxc

    git-crypt
    home-manager
    _7zz
  ];

  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv = {
      enable = true;
    };
  };
}
