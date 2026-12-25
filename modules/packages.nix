{ pkgs, lib, hostConfig, unstablePkgs, llamaPackage, ... }:
{
  # All packages, including machine-specific additions.
  home.packages = with pkgs; [
    asciidoctor-with-extensions
    baobab
    devenv
    ffmpeg # pi-listen
    cachix
    sshs
    direnv
    pinta
    devbox
    shfmt
    meld
    pdfarranger
    yazi
    eza
    bat
    fzf
    fd
    htop
    unstablePkgs.nvtopPackages.full
    gitFull
    starship
    nerd-fonts.jetbrains-mono
    zsh-syntax-highlighting
    zsh-fast-syntax-highlighting
    zsh-autocomplete
    zsh-nix-shell
    zsh-z
    lazygit
    gitui
    lf
    lldb
    sshfs
    firefox
    vscode
    inotify-tools
    xclip
    # Wayland counterpart of xclip (wl-copy / wl-paste). xclip alone is X11-only,
    # so under a Wayland session there was no CLI clipboard at all.
    wl-clipboard
    nix-tree
    proton-pass
    protonmail-desktop
    protonvpn-gui
    uv
    steam
    obs-studio
    vlc
    wget
    ncdu
    podman
    distrobox
    spotatui
    spotify
    unstablePkgs.herdr
    libreoffice
  ]
  # Conditional nodejs package
  ++ (if (hostConfig.enableNodejs or false) then with pkgs; [ nodejs ] else [])
  # Machine-specific packages (ROCm/LLM stack, etc.)
  ++ (if hostConfig.enableLlm then with pkgs; [
    # Which llama.cpp build — see llamaSource/llamaBackend in flake.nix / hosts/
    llamaPackage
    rocmPackages.rocminfo
    rocmPackages.rocm-smi
    unstablePkgs.python314Packages.huggingface-hub
    # open-webui
  ] else [])
  ++ hostConfig.extraPackages
  ++ hostConfig.extraUnstablePkgs;
}
