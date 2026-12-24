# vim:sw=2
# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  lib,
  pkgs,
  specialArgs,
  ...
}: let
  mypkgs = specialArgs.mypkgs;
in
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../desktop/minecraf.nix
    ];

  # Use the systemd-boot EFI boot loader.
  # boot.loader.systemd-boot.enable = true;
  # boot.loader.efi.canTouchEfiVariables = true;
  boot.loader = {
    efi.canTouchEfiVariables = true;
    grub.enable = true;
    grub.device = "nodev";#"/dev/disk/by-id/wwn-0x5001b448b5061f86-part1";
    grub.efiSupport = true;
    /* For some reason this doesn't work anymore?
    grub.theme = pkgs.sleek-grub-theme.override {
      withStyle = "white";
      withBanner = "Choose an OS";
    };
    #*/
  };
  boot.kernel.sysctl."kernel.sysrq" = 1;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "lizzie-desktop"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  qt = {
    enable = true;
    platformTheme = "kde";
  };
  # Set your time zone.
  # time.timeZone = "Europe/Amsterdam";

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Select internationalisation properties.
  # i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  # Enable the X11 windowing system.
  # services.xserver.enable = true;
  services.kmscon.enable = true;

  # Enable the GNOME Desktop Environment.
  # services.displayManager.gdm.enable = true;
  # services.desktopManager.gnome.enable = true;

  # Enable the Plasma Desktop Environment.
  services.displayManager.plasma-login-manager.enable = true;
  services.desktopManager.plasma6.enable = true;

  services.flatpak.enable = true;

  # Configure keymap in X11
  # services.xserver.xkb.layout = "us";
  # services.xserver.xkb.options = "eurosign:e,caps:escape";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound.
  # services.pulseaudio.enable = true;
  # OR
  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.lizzie = {
    isNormalUser = true;
    initialPassword = "dont4get2change";
    group = "lizzie";
    extraGroups = [
      "wheel" # Enable ‘sudo’ for the user.
      config.hardware.i2c.group
    ];
    packages = with pkgs; [
      tree
      lazygit
      imhex
      unityhub
      alcom
      wineWow64Packages.stagingFull
      tiled
      wl-clipboard
      blender
      sm64coopdx
      shader-slang
      mpv
      emmylua-check
      emmylua-formatter
      emmylua-ls
      ffmpeg
      gh
      git-subrepo
      nerd-fonts.hack
      jq
      keepassxc
      krita
      lmms-full
      luajit
      sm64coopdx
      rlwrap
      godot
      kdePackages.kdialog
      audacity
      gdb
      yt-dlp
    ];
  };

  users.groups.lizzie = {};

  # programs.firefox.enable = true;
  programs.zsh.enable = true;
  programs.partition-manager.enable = true;
  programs.septabee.enable = true;
  programs.kde-pim = {
    enable = true;
    kontact = true;
    kmail = true;
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = (with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    hotspot
    wget
    git
    neovim
    ripgrep
    kdePackages.kaccounts-providers
    kdePackages.kaccounts-integration
  ]) ++ (with mypkgs; [
    love
  ]);

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      PermitUserEnvironment = true;
      PrintLastLog = false;
    };
  };
  services.ddccontrol.enable = true;

  # Open ports in the firewall.
  networking.firewall.allowedTCPPorts = [ 3389 ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  documentation.man.enable = true;
  documentation.dev.enable = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.11"; # Did you read the comment?

}

