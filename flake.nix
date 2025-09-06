{
  description = "A Nix flake for a JupyterLab environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }:
    let
      system = "x86_64-linux"; # Adjust for your system (e.g., "aarch64-darwin" for macOS)
      pkgs = import nixpkgs { inherit system; };
      jupyterEnv = pkgs.python3.withPackages (ps: [
        ps.jupyterlab
        ps.notebook
        ps.numpy
        ps.pandas
        # Add more Python packages as needed
      ]);
    in
    {
      # Define the default package
      packages.${system}.default = jupyterEnv;

      # Define an app for running JupyterLab
      apps.${system}.jupyter = {
        type = "app";
        program = "${jupyterEnv}/bin/jupyter-lab";
      };

      # Optionally, define a devShell for development
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = [ jupyterEnv ];
      };
    };
}
