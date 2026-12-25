{ config, ... }:

let
  sopsFile = ./secrets.yml;
  peer = name: publicKey: hostId: {
    inherit name publicKey;
    presharedKeyFile = config.sops.secrets."wireguard/preshared_keys/${name}".path;
    allowedIPs = [
      "10.10.11.${hostId}/32"
      "fdcc:ad94:bacf:61a4::cafe:${hostId}/128"
    ];
  };
in
{
  sops.secrets = {
    "wireguard/private_key" = { inherit sopsFile; };
    "wireguard/preshared_keys/phone" = { inherit sopsFile; };
    "wireguard/preshared_keys/xgm" = { inherit sopsFile; };
    "wireguard/preshared_keys/xgm-work" = { inherit sopsFile; };
  };

  networking = {
    wireguard.interfaces.wg0 = {
      ips = [
        "10.10.11.254/24"
        "fdcc:ad94:bacf:61a4::cafe:254/112"
      ];
      listenPort = 51820;
      mtu = 1420;
      privateKeyFile = config.sops.secrets."wireguard/private_key".path;
      peers = [
        (peer "phone" "8l2PKUUFsqIH1lNJqdmmWbqHb9uwwZ8fnDWP8iwd4mM=" "4")
        (peer "xgm" "Cj2iVKwHvClyyEhkGX7vLyRcSSKuEM96/KVr4D4/hRA=" "5")
        (peer "xgm-work" "N6YNzvHpHCAw1IrNsfskXkh83fYKe8fIezaRVox3xCc=" "6")
      ];
    };
    nat = {
      enable = true;
      externalInterface = "enp3s0";
      internalIPs = [ "10.10.11.0/24" ];
    };
  };
}
