{ config, ... }:

let
  sopsFile = ./secrets.yml;
  lanInterface = "enp3s0";
  reservation = hostId: {
    hw-address = config.sops.placeholder."kea/mac_addresses/host_${hostId}";
    ip-address = "10.10.10.${hostId}";
  };
in
{
  sops = {
    secrets = {
      "kea/mac_addresses/host_120" = { inherit sopsFile; };
      "kea/mac_addresses/host_121" = { inherit sopsFile; };
    };
    templates."kea-dhcp4.json" = {
      owner = "kea";
      restartUnits = [ "kea-dhcp4-server.service" ];
      content = builtins.toJSON {
        Dhcp4 = {
          authoritative = true;
          valid-lifetime = 86400;
          interfaces-config = {
            interfaces = [ lanInterface ];
            service-sockets-max-retries = 120;
            service-sockets-retry-wait-time = 5000;
          };
          lease-database = {
            type = "memfile";
            persist = true;
            name = "/var/lib/kea/dhcp4.leases";
          };
          subnet4 = [
            {
              id = 1;
              subnet = "10.10.10.0/24";
              pools = [ { pool = "10.10.10.120 - 10.10.10.199"; } ];
              option-data = [
                {
                  name = "routers";
                  data = "10.10.10.1";
                }
                {
                  name = "domain-name-servers";
                  data = "10.10.10.3";
                }
              ];
              reservations = map reservation [
                "120"
                "121"
              ];
            }
          ];
        };
      };
    };
  };

  services.kea.dhcp4 = {
    enable = true;
    configFile = config.sops.templates."kea-dhcp4.json".path;
  };

  networking.firewall.interfaces.${lanInterface}.allowedUDPPorts = [ 67 ];
}
