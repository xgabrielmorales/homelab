{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./kea.nix
    ./wireguard.nix

    # Core system
    ./firewall.nix
    ../../modules/core/sops.nix
    ../../modules/core/boot.nix
    ../../modules/core/firewall.nix
    ../../modules/core/locale.nix
    ../../modules/core/networking.nix
    ../../modules/core/nix.nix
    ../../modules/core/security.nix

    # Hardware support
    ../../modules/hardware/audio.nix
    ../../modules/hardware/bluetooth.nix

    # System settings
    ../../modules/system/run0.nix
    ../../modules/system/user.nix
    ../../modules/system/packages.nix

    # Services
    ../../modules/services/k3s.nix
    ../../modules/services/ssh.nix
  ];

  networking.interfaces.enp3s0.ipv4.addresses = [
    {
      address = "10.10.10.3";
      prefixLength = 24;
    }
  ];

  system.stateVersion = "25.11";
}
