{ pkgs }:
with pkgs;
[
  bat
  brotli
  git
  htop
  jq
  mergiraf
  pv
  ripgrep
  silver-searcher-ng
  tmux
  zstd

  devenv
  devbox

  ldns
  knot-dns

  postgresql
  # prometheus
  # prometheus.cli

  blocky
  coredns
  curlie
  delta
  difftastic
  dnscontrol
  duckdb
  dust
  eza
  fd
  gitui
  jujutsu
  k9s
  lazygit
  lego
  nebula
  rbw
  rclone
  syncthing
  tig
  zola

  #lsd
  #lla
  #minio-client
  #yazi
]
