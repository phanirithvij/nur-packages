{
  stdenv,
}:
let
  f = builtins.getFlake "github:linyinfeng/oranc/6383df07bb6829a3c1fafead05723a2ea5abf0d3";
in
f.packages.${stdenv.hostPlatform.system}.default
