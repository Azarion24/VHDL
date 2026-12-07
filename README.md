# VHDL Projects

Digital design projects in VHDL, from basic arithmetic blocks to a simple microprocessor. Each design comes with a testbench and its own README.

## Projects

| Project | Description |
|---|---|
| [uM](uM) | Simple microprocessor with general-purpose registers, ROM and RAM, a stack for subroutines, interrupt handling, and arithmetic, logic and branch instructions |
| [Mul4x4](Mul4x4) | 4x4-bit array multiplier built from AND gates and full adders |
| [N_ADDER](N_ADDER) | Generic N-bit ripple-carry adder built with a `generate` statement |
| [Counter_Up_Down](Counter_Up_Down) | 8-bit up/down counter with asynchronous reset, enable and parallel load |
| [twoprocess_1010_detector](twoprocess_1010_detector) | "1010" sequence detector implemented as a two-process finite state machine |

## Simulation

Every folder contains a testbench (`Test.vhd` or `Test_bench.vhd`). The designs can be simulated in ModelSim, Quartus, Vivado or GHDL.
