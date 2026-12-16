{
  stdenv,
}:
let
  f = builtins.getFlake "github:linyinfeng/oranc/8b6bb05d580b41326f808f3792a3b146995c6a26";
in
f.packages.${stdenv.hostPlatform.system}.default
