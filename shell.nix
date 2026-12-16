{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  nativeBuildInputs = with pkgs; [
    rustup
  ];

  shellHook = ''
    rustup default stable
    rustup component add rust-src rustfmt clippy
    rustup target add x86_64-unknown-linux-gnu
  '';
}
