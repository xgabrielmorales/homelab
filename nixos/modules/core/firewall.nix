{ lib, ... }:

let
  clusterNodes = [
    "10.10.10.3"
    "10.10.10.37"
  ];
  podNetwork = "10.42.0.0/16";
  lanAndVpn = "10.10.10.0/23";

  # VPN clients reach the manager from the wireguard pod, so SSH must also accept the pod network
  sshSources = [
    lanAndVpn
    podNetwork
  ];
  clusterSources = clusterNodes ++ [ podNetwork ];

  acceptFrom =
    sources: protocol: port:
    lib.concatMapStrings (source: ''
      iptables -A nixos-fw -p ${protocol} -s ${source} --dport ${toString port} -j nixos-fw-accept
    '') sources;
in
{
  networking.firewall = {
    enable = true;
    allowPing = true;
    logRefusedConnections = true;
    extraCommands = lib.concatStrings [
      (acceptFrom sshSources "tcp" 22) # SSH
      (acceptFrom clusterSources "tcp" 9100) # prometheus node-exporter (hostNetwork)
      (acceptFrom clusterSources "tcp" 10250) # k3s kubelet
      (acceptFrom clusterSources "udp" 8472) # k3s flannel VXLAN
    ];
  };
}
