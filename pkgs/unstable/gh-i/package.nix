{
  fetchFromGitHub,
  gh-i,
}:
gh-i.overrideAttrs (
  finalAttrs: _: {
    version = "0.0.10-unstable-2026-12-04";
    src = fetchFromGitHub {
      owner = "gennaro-tedesco";
      repo = "gh-i";
      rev = "ecffc4ab0192245842f44aba8af9fa157c52c910";
      hash = "sha256-u/45Lle1FiOEZGFOODi5Sd7RzauPujXVq0DT2z3VPnE=";
    };
    vendorHash = "sha256-eqSAwHFrvBxLl5zcZyp3+1wTf7+JmpogFBDuVgzNm+w=";
  }
)
