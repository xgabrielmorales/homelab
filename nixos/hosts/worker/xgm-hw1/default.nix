_:

{
  imports = [ ./hardware-configuration.nix ];

  networking.interfaces.eno1.ipv4.addresses = [
    {
      address = "10.10.10.4";
      prefixLength = 24;
    }
  ];

  system.stateVersion = "26.11";
}
