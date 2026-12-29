{pkgs, ...}: let
  commonPackages = with pkgs; [
    libiconv
    gcc
    pnpm
    vscode-langservers-extracted
    oxlint
    oxfmt

    typescript
    tsx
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
