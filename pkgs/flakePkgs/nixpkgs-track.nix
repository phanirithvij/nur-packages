{
  stdenv,
}:
let
  f = builtins.getFlake "github:uncenter/nixpkgs-track/ec171f87bd6e557cb9cc5a69306bc102e4997f4a";
in
f.packages.${stdenv.hostPlatform.system}.default.overrideAttrs (old: {
  pname = "nixpkgs-track";
  patches = (old.patches or [ ]) ++ [
    ./0001-fix-add-version-in-cargo.toml.patch
  ];
  meta.mainProgram = "nixpkgs-track";
})
