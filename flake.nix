{
  description = "Tang Nano 20K FPGA Development Environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          name = "tang20k";

          buildInputs = with pkgs; [
            # === FPGA Toolchain ===
            yosys # RTL synthesis (synth_gowin)
            nextpnr # P&R (nextpnr-himbaechel with Gowin uarch)
            python3Packages.apycula # gowin_pack, gowin_bba
            openfpgaloader # Bitstream flashing via USB-C

            # === Simulation & Debug ===
            iverilog # Verilog simulation
            gtkwave # Waveform viewer
            verilator # Fast Verilog simulator / lint

            # === Utilities ===
            python3 # For scripting
            just # Command runner
          ];
        };
      }
    );
}
