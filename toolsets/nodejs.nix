{pkgs, ...}: let
  commonPackages = with pkgs; [
    libiconv
    gcc
    pnpm
    vscode-langservers-extracted
    oxlint
    oxfmt

    typescript
    (tsx.overrideAttrs (old: {
      postInstall =
        (old.postInstall or "")
        + ''
          cp package.json "$out/lib/tsx/"
        '';
    }))
  ];
in {
  "22" = {
    packages =
      commonPackages
      ++ [
        pkgs.nodejs_22
      ];
  };
  "24" = {
    packages =
      commonPackages
      ++ [
        pkgs.nodejs_24
      ];
  };
}
