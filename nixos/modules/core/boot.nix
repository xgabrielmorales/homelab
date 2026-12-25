_:

{
  boot = {
    consoleLogLevel = 0;
    loader = {
      efi.canTouchEfiVariables = true;
      systemd-boot = {
        configurationLimit = 15;
        editor = false;
        enable = true;
      };
    };
    tmp.cleanOnBoot = true;
  };
}
