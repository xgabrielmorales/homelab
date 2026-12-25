[working-directory('nixos')]
update:
    nix flake update

[working-directory('nixos')]
deploy-manager host:
    nh os switch . -H xgm-homelab-manager --build-host {{ host }} --target-host {{ host }}

[working-directory('nixos')]
deploy-worker name host:
    nh os switch . -H {{ name }} --build-host {{ host }} --target-host {{ host }}

[working-directory('nixos')]
test-manager host:
    nh os test . -H xgm-homelab-manager --build-host {{ host }} --target-host {{ host }}

[working-directory('nixos')]
test-worker name host:
    nh os test . -H {{ name }} --build-host {{ host }} --target-host {{ host }}
