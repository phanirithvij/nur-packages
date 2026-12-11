{
  stdenv,
}:
let
  f = builtins.getFlake "github:numtide/system-manager/f4fcf9d73fb25bc0ac932c4132806dfcce9d5fe6";
in
f.packages.${stdenv.hostPlatform.system}.default
