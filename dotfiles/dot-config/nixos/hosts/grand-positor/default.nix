{ config, lib, pkgs, ... }:

{
  networking.hostName = "grand-positor";

  imports = [
    ./users.nix
    ./hardware-configuration.nix
    ./boot-bugfix.nix
    ../../modules/gnome/FORCE-disable-gui-on-startup.nix

    ../../modules/ssh-access.nix
    ../../modules/wireguard-client.nix
    ../../modules/wol.nix

    ../../modules/build-aarch64-linux.nix

    # ../../modules/nvidia/nvidia-geforce-gtx-1650.nix
    ../../modules/amd-radeon/nvtop.nix

    # ../../modules/llm/ollama/ollama-vulkan.nix
    ../../modules/llm/llama-cpp

    ../../modules/gnome/gnome-wayland.nix
    ../../modules/node-exporter.nix
    ../../modules/openrgb.nix

  ];
  
  mainUsername = "grumpert";

  wol.net_interface = "enp5s0";

  wg-home = {
    serverPrivateKeyPath = "/keys/wireguard-server.key";
    serverEndpoint = "192.168.1.10:51820";  # RPI on local network
    clientPublicKey = "a6ZmliQ/oSwTPl1jPhUXnoAfAoZuw12+1dsbWAve8n0=";
    clientAddresses = ["10.8.0.5/32"];
  };

  # Stop VM going to sleep / suspending
  powerManagement.enable = false;
}
