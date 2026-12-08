{
  flake.modules.nixos.base = {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;

      settings = {
        General = {
          # Advertise BR/EDR and LE so both classic and low-energy devices are found.
          ControllerMode = "dual";
          # Required for the BlueZ battery provider interface, which the COSMIC
          # applet and gnome bluetooth-battery-meter read device battery from.
          Experimental = true;
          # Let a device hold more than one profile at once (e.g. headset + A2DP).
          MultiProfile = "multiple";
        };

        Policy.AutoEnable = true;
      };
    };
  };
}
