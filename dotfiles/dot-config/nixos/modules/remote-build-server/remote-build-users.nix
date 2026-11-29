{ ... }:

{
    config = {
        users.groups.remote-nixbuilder = {};

        
        users.users.remote-nixbuilder = {
            isSystemUser = true;
            group = "remote-nixbuilder";
            useDefaultShell = true;

            openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFY1L0MmO9xsn3hozAliti7PwWpw943xASqQVV1kjq+4 root@Bens-MacBook-Pro-2.local" ];
        };


        nix.settings.trusted-users = [ "remote-nixbuilder" ];
    };
}
