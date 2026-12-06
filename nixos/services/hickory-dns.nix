{ den, ... }: {
  den.aspects.hickory-dns.nixos = {
    networking.firewall.allowedTCPPorts = [ 53 ];
    networking.firewall.allowedUDPPorts = [ 53 ];

    services.resolved.settings.Resolve.DNSStubListener = "no";

    services.hickory-dns = {
      enable = true;
      settings = {
        zones = [
          {
            zone = "internal.kgb33.dev.";
            zone_type = "Primary";
            file = ./hickory-dns/internal.zone;
          }
          {
            zone = "kgb33.dev.";
            zone_type = "Primary";
            file = ./hickory-dns/kgb33.dev.zone;
          }
          {
            zone = ".";
            zone_type = "External";
            stores = {
              type = "forward";
              name_servers = [
                {
                  ip = "8.8.8.8";
                  trust_negative_responses = false;
                  connections = [
                    {
                      port = 53;
                      protocol.type = "udp";
                    }
                    {
                      port = 53;
                      protocol.type = "tcp";
                    }
                  ];
                }
              ];
            };
          }
        ];
      };
    };
  };

  den.hosts.x86_64-linux.check-hickory-dns = {
    intoAttr = [ ];
    aspect = den.aspects.hickory-dns;
  };
}
