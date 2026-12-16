{
  stdenv,
}:
let
  f = builtins.getFlake "github:ghostty-org/ghostty/86836ac85f02af3443454f0731b176b1b73211bf";
in
f.packages.${stdenv.hostPlatform.system}.default
