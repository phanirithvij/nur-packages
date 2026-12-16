{
  git-bug,
  fetchFromGitHub,
  pnpm_10,
  fetchPnpmDeps,
}:
git-bug.overrideAttrs (
  finalAttrs: prevAttrs: {
    pname = "git-bug";
    version = "0.12.0-unstable-2026-12-16";
    src = fetchFromGitHub {
      owner = "git-bug";
      repo = "git-bug";
      rev = "890105628b776b45c226852c292981493d37c1d4";
      hash = "sha256-dVnbq89sK50U6VMqdylmBWHeWeJmpp3ZLdL1thYY34o=";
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
