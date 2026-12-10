# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, lib, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules/ephem-server.nix
    ];

  # networking.nat.enable = true;
  # networking.nat.internalInterfaces = ["ve-+"];  # All container interfaces
  # networking.nat.externalInterface = "ens160";

  # Do not change after install; see `man configuration.nix` / nixos.org options for stateVersion.
  system.stateVersion = "25.05";

  # age.identityPaths = [ "/home/dylan/.config/sops/age/keys.txt" ];

  # Enable cloudflare tunnel
  age.secrets.cloudflared-creds = {
      file = ../../secrets/cloudflaredCreds.age;
      mode = "0440";
      owner = "root";
      group = "root";
  };

  services.cloudflared = {
    enable = true;
    tunnels = {
      "6299e448-c9b3-4f45-b747-cc06da1529ea" = {
        credentialsFile = "${config.age.secrets.cloudflared-creds.path}";
        ingress = {
            "quicktoc.mystreamer.cx" = "http://192.168.100.1:8055";
        };
        default = "http_status:404";
      };
    };
  };
}
