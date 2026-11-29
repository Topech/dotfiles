{ ... }:

{
    imports = [
        ./remote-build-users.nix
        ./build-aarch64-linux.nix
    ];

    # 0 means all cpu cores
    nix.settings.cores = 0;
}
