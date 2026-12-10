# Replica of ephem for trying changes before production (see README, "ephem-test").
# Same profile as ephem, but no Cloudflare tunnel: services are reached on the LAN via mDNS.

{ config, pkgs, lib, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules/ephem-server.nix
    ];

  # Do not change after install; see `man configuration.nix` / nixos.org options for stateVersion.
  system.stateVersion = "26.05";

  # mDNS: reachable as ephem-test.local (e.g. http://ephem-test.local:2342)
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    settings.publish = {
      disable-publishing = false;
      publish-addresses = true;
    };
  };
}
