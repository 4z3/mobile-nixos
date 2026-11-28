{ mobile-nixos
, fetchurl
, ...
}:

mobile-nixos.kernel-builder rec {
  version = "6.18.65";
  configfile = ./config.aarch64;

  src = fetchurl {
    url = "mirror://kernel/linux/kernel/v6.x/linux-${version}.tar.xz";
    hash = "sha256:07c0jpy8rb6iz2bxwiqnv9xf5z33czlgjahfb85wb7ghavwhc9n9";
  };

  patches = [
    # gitlab.com/sdm845-mainline/linux, sdm845-6.18.2-r0, rebased
    ./0000-sdm845-mainline.patch.xz
    ./0001-enable-usb-host-by-modifying-dr_mode.patch
    ./0002-drm-msm-dpu-keep-the-interrupt-numbers-on-disable.patch
  ];

  isModular = false;
  isCompressed = "gz";
}
