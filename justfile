# Builds a VM
build:
    nix --experimental-features 'nix-command flakes' build -L .#nixosConfigurations.tilapio.config.system.build.vmWithDisko

# executes the VM
run: clean build
    QEMU_KERNEL_PARAMS=console=ttyS0 ./result/bin/disko-vm;

# Cleans the VM
clean:
    rm -f *.qcow2

# Garbage collect: drops the ./result root, then user (home-manager) and system generations
gc:
    rm -f result
    nix-collect-garbage -d
    sudo nix-collect-garbage -d

# Initializes nix repl
repl:
    nix repl --experimental-features 'nix-command flakes'

# Updates lockfile
update:
    nix flake update --extra-experimental-features nix-command --extra-experimental-features flakes

# Deploy to a remote NixOS host over SSH: just deploy Atun
deploy host:
    nixos-rebuild switch --flake .#{{host}} --target-host {{host}}.local --sudo --ask-sudo-password

# SSH into the local test VM (run 'just run' first)
ssh-vm:
    ssh -p 2222 syonekura@localhost
