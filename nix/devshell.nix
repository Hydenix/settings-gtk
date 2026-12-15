{
  perSystem =
    { pkgs, ... }:
    {
      devShells.default = pkgs.mkShell {
        packages = [
          pkgs.nixfmt
          pkgs.tack
        ];
      };
    };
}
