{
  git-bug,
  fetchFromGitHub,
  pnpm_10,
  fetchPnpmDeps,
}:
git-bug.overrideAttrs (
  finalAttrs: prevAttrs: {
    pname = "git-bug";
    version = "0.12.0-unstable-2026-12-11";
    src = fetchFromGitHub {
      owner = "git-bug";
      repo = "git-bug";
      rev = "a6785ebba7f84b912c7ef1a64f687bd4e9457c1b";
      hash = "sha256-Z48MqM5aAhBEP6aW7T5ZdfYKySpc2oFOTppg05AHHPU=";
    };
    vendorHash = "sha256-UdegCeOVSfkozHuss2XQFS8zniExKE2kG7tbm/FXpac=";
    ldflags = (prevAttrs.ldflags or [ ]) ++ [ "-s" ];

    webui = git-bug.webui.overrideAttrs (
      _: _: {
        inherit (finalAttrs) src version;
        pnpmDeps = fetchPnpmDeps {
          sourceRoot = "source/webui";
          inherit (finalAttrs)
            pname
            version
            src
            ;
          pnpm = pnpm_10;
          fetcherVersion = 5;
          hash = "sha256-jzBHUOXZFRRDfUWCq8vzNl9Av5xUWLpbX0Xtj/bcGCQ=";
        };
      }
    );
  }
)
