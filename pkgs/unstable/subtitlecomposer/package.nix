{
  fetchFromGitLab,
  subtitlecomposer,
}:
subtitlecomposer.overrideAttrs (
  _: _: {
    version = "0.8.2-unstable-2026-12-16";
    src = fetchFromGitLab {
      domain = "invent.kde.org";
      owner = "multimedia";
      repo = "subtitlecomposer";
      rev = "bb5adcf41d56625deef8106668574084301d2436";
      hash = "sha256-ZyOIDr3TeqPH6aFFrk5atU8ARqJQ1AeX5b36FemKYr4=";
    };
  }
)
