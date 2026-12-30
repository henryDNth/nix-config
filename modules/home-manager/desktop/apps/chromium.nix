{
  flake.modules.homeManager.base = {
    programs.chromium = {
      enable = true;
      extensions = [
        { id = "cjpalhdlnbpafiamejdnhcphjbkeiagm"; } # uBlock Origin
        { id = "eimadpbcbfnmbkopoojfekhnkhdbieeh"; } # Dark Reader
      ];
    };
  };

  flake.modules.homeManager.personal = {
    programs.chromium.extensions = [
      { id = "ghmbeldphafepmbegfdlkpapadhbakde"; } # ProtonPass
      { id = "mdjildafknihdffpkfmmpnpoiajfjnjd"; } # Consent-O-Matic
      { id = "mnjggcdmjocbbbhaepdhchncahnbgone"; } # SponsorBlock for YouTube
      { id = "gebbhagfogifgggkldgodflihgfeippi"; } # Return YouTube Dislike
    ];
  };
}
