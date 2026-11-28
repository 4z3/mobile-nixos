{ mobile-nixos
, fetchFromGitLab
, ...
}:

mobile-nixos.kernel-builder {
  version = "6.18.2";
  configfile = ./config.aarch64;

  src = fetchFromGitLab {
    owner = "sdm845-mainline";
    repo = "linux";
    rev = "sdm845-6.18.2-r0";
    hash = "sha256-soYYU4xY18igqLw/FFv2QJmcV7bgiNDc8GwjKIBVSIc=";
  };

  patches = [
    ./0001-enable-usb-host-by-modifying-dr_mode.patch
    ./0002-drm-msm-dpu-keep-the-interrupt-numbers-on-disable.patch
  ];

  isModular = false;
  isCompressed = "gz";
}
