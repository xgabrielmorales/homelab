_:

{
  networking.firewall = {
    allowedTCPPorts = [
      53 # DNS
      80 # HTTP
      443 # HTTPS
      6443 # k3s API (kubectl)
      6881 # qBittorrent peers (hostPort)
      2222 # forgejo git SSH (hostPort)
      25565 # minecraft (hostPort)
    ];
    allowedUDPPorts = [
      53 # DNS
      51820 # Wireguard
      6881 # qBittorrent peers (hostPort)
    ];
  };
}
