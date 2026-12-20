{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {
  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        workgroup = "WORKGROUP";
        "server string" = config.hostname;
        "netbios name" = config.hostname;
        security = "user";
        # "use sendfile" = "yes";
        # "max protocol" = "smb2";
        # note: localhost is the ipv6 localhost ::1
        # Make sure the ip address of the home network is in hosts allow
        "hosts allow" = "192.168.2. 127.0.0.1 localhost";
        "hosts deny" = "0.0.0.0/0";
        "guest account" = "nobody";
        "map to guest" = "bad user";
      };
    }; 
  };

  # This is to be discoverable by Windows
  services.samba-wsdd = {
    enable = false;
    openFirewall = true;
  };

  # Necessary to connect to a computer using it's netbios name
  # https://nixos.wiki/wiki/Samba#Firewall_configuration
  # This config represent the following iptables command converted to nftables (used AI to help make it)
  # iptables -t raw -A OUTPUT -p udp -m udp --dport 137 -j CT --helper netbios-ns'';
  networking.nftables.tables."samba_netbios" = lib.mkIf config.networking.firewall.enable {
    family = "inet";
    content = ''
      ct helper netbios-ns {
        type "netbios-ns" protocol udp;
      }

      chain output {
        type filter hook output priority filter;
        udp dport 137 ct helper set "netbios-ns"
      }
    '';
  };

  # This is needed to be able to access the share by hostname
  services.avahi = {
    enable = true;
    openFirewall = true;

    settings.publish.disable-publishing = false;
    settings.publish.disable-user-service-publishing = false;
    settings.publish.publish-addresses = true;
  };
}