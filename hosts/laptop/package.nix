{lib, config, pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
  libreoffice
  hyprpicker
  cargo
  rustc
  rustfmt
  rust-analyzer
  pkg-config
  google-chrome
  nix-ld
  python3Packages.scapy
  python3Packages.python-lsp-server
  python3Packages.python-lsp-black
  python3
  prusa-slicer
  wl-clipboard
  tailscale
  htop
  btop
  acpi
  eden
  unrar
  parted
  kdePackages.dolphin
  vulkan-tools
  vulkan-loader
  wine
  sqlite
  libGL
  zip
  unzip
  blueman
  swaynotificationcenter
  pavucontrol
	helix
	wireguard-tools
	hyprlock
	discord
	grim
	slurp
	wofi
	steam
	git
	kitty
	stow
	zsh
	zoxide
	firefox
	hyprpaper
	hyprcursor
  ];
}
