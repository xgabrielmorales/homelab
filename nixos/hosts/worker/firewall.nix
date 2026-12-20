_:

{
  networking.firewall = {
    enable = true;
    allowPing = true;
    allowedTCPPorts = [
      22 # SSH
      9100 # prometheus node-exporter (hostNetwork)
      10250 # k3s kubelet
    ];
    allowedUDPPorts = [
      8472 # k3s flannel VXLAN
    ];
  };
}
