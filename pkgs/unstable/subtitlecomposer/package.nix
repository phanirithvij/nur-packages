{
  fetchFromGitLab,
  subtitlecomposer,
}:
subtitlecomposer.overrideAttrs (
  _: _: {
    version = "0.8.2-unstable-2026-12-09";
    src = fetchFromGitLab {
      domain = "invent.kde.org";
      owner = "multimedia";
      repo = "subtitlecomposer";
      rev = "c1099783ba842e3b24904f9880d1fd1ee30c33db";
      hash = "sha256-5jWuCLjePM4TijGlaeLzcPTnz81UcWlu5abKHB6Sq4s=";
    };
  }
)
