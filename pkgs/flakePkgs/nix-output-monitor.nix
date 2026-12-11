{
  fetchpatch2,
  stdenv,
}:
let
  f = builtins.getFlake "github:maralorn/nix-output-monitor/432a33fc9ec3b2b4a295e0f7b3a5fddbc061c0c7";
in
f.packages.${stdenv.hostPlatform.system}.default
