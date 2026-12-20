# Homelab

## Stack

Servers run [NixOS](https://nixos.org/). NixOS secrets managed with [sops-nix](https://github.com/Mic92/sops-nix),
encrypted with a post-quantum [age](https://github.com/FiloSottile/age) key (hybrid ML-KEM-768 + X25519).

| Component          | Technology                                                                                                                                                     |
| ------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| OS                 | [NixOS](https://nixos.org/)                                                                                                                                    |
| Orchestration      | [Kubernetes](https://kubernetes.io/) ([k3s](https://k3s.io/))                                                                                                  |
| Reverse Proxy      | [Traefik](https://traefik.io/) (bundled with k3s, auto-discovery via `Ingress`)                                                                                |
| Secrets            | [Sops](https://github.com/getsops/sops) + [sops-nix](https://github.com/Mic92/sops-nix) + [age](https://github.com/FiloSottile/age) (post-quantum)             |
| Certificates       | [Let's Encrypt](https://letsencrypt.org/) (ACME)                                                                                                               |
| DNS Challenge      | [Cloudflare](https://www.cloudflare.com/)                                                                                                                      |
| Observability      | [kube-prometheus-stack](https://github.com/prometheus-community/helm-charts) + [Loki](https://grafana.com/oss/loki/) + [Alloy](https://grafana.com/oss/alloy/) |
| GitOps             | [Flux](https://fluxcd.io/)                                                                                                                                     |
| Dependency Updates | [Renovate](https://docs.renovatebot.com/)                                                                                                                      |

## Services

Some of the services I am currently self-hosting:

- [4get](https://git.lolcat.ca/lolcat/4get): Search engine aggregator.
- [Forgejo](https://forgejo.org/): Git server.
- [Invidious](https://invidious.io/): YouTube alternative frontend with no ads and no tracking.
- [Jellyfin](https://jellyfin.org/): Media server for open source movies and TV shows.
- [Technitium](https://technitium.com/dns/): Recursive DNS server that also blocks ads.
- [WireGuard](https://www.wireguard.com/): VPN to access my home network.

## Deploy

The cluster is [k3s](https://k3s.io/), enabled declaratively using NixOS modules under `nixos/`. Everything under `k8s/`
is reconciled by [Flux](https://fluxcd.io/), which watches this repo's `trunk` branch. Flux decrypts SOPS secrets using
the post-quantum age key.

## FAQ

<details>
<summary>What hardware do you use?</summary>

- Manager: Mini PC (Intel N150, 16GB RAM)
- Worker: Recycled Laptop (Intel Core i3-10110U, 8GB RAM)

**Last verified: December 20, 2026**
</details>
