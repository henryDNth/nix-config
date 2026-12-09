{ inputs, lib, ... }:
{
  # The upstream flake pins a fixed-output hash against the *moving*
  # `curseforge-latest-linux.AppImage` URL, so the build breaks every time
  # CurseForge republishes. Upstream is still pinned at 1.328.0-43478.43478
  # while that URL now serves 1.330.1-44697.44697.
  #
  # The hash lives in a `fetchurl` whose store path is interpolated into the
  # package's installPhase, so `overrideAttrs` can't reach it. Rebuild from the
  # input's own package.nix with a corrected `appimage` attrset instead.
  #
  # This needs re-pinning on every upstream AppImage release; drop it once
  # https://github.com/spitfire05/curseforge-appimage-nix catches up.
  flake.overlays.curseforge-pin =
    final: _prev:
    lib.optionalAttrs (inputs ? curseforge) {
      curseforge = import (inputs.curseforge + "/nix/package.nix") {
        pkgs = final;
        appimage = inputs.curseforge.appimage // {
          version = "1.330.1-44697.44697";
          sha256 = "sha256-fJfLdnQcVyYA0YpyNTnK0NDJV2aMVlPQkqKn6mBb/k4=";
        };
      };
    };
}
