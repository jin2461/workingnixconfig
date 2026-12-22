{lib, config, pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #  wget
  wl-clipboard
  htop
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
