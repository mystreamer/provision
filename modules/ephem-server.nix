# Shared profile for ephem and ephem-test: services, desktop, packages, home-manager.
# Host-specific bits (hardware, stateVersion, tunnel) stay in machines/<host>/default.nix.

{ config, pkgs, lib, ... }:

{
  imports =
    [
      ./nixos-base.nix
      ./desktop.nix
      ../programs/services
    ];

  # Service ports (xrdp's 3389 is opened in modules/desktop.nix)
  networking.firewall.allowedTCPPorts = [ 2342 3000 8045 ];
  networking.firewall.allowedUDPPortRanges = [ { from = 60000; to = 61000; } ];

  ### SYSTEM-APPS ###
  environment.systemPackages = with pkgs; [
    gh
    cloudflared
    mosh
  ];

  nixpkgs.config.problems.handlers = {
    flet.broken = "warn";
  };

  age.secrets.postgresCreds = {
      file = ../secrets/postgresCreds.age;
      mode = "0440";
      owner = "root";
      group = "root";
  };

  ### HOME MANAGER ###
  home-manager.users.dylan = {
      imports = [ ./home/nixos.nix ];
      home.stateVersion = "26.05";

      programs.git.settings.url."git@github.com:".insteadOf = "https://github.com/";
  };
}
