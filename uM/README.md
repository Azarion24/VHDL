# Microprocessor in VHDL

## Description

This project implements a microprocessor in VHDL. It includes essential components such as:

- General-purpose registers,
- ROM and RAM memory,
- Stack for subroutine handling,
- Interrupt handling,
- Arithmetic, logical, and control instructions.

## Project Structure

### Files

- **`uM.vhd`** - Main file containing the microprocessor description.
- **`testbench.vhd`** - Test file for simulating the microprocessor's operation.

### Instructions

The microprocessor supports the following instructions:

#### Memory Instructions

- `LDI` - Load an immediate value into a register.
- `LD` - Load a value from memory into a register.
- `LDS` - Load a value from RAM into a register.
- `ST` - Store a value from a register into memory.
- `STS` - Store a value from a register into RAM.

#### Arithmetic Operations

- `ADC` - Add with carry.
- `ADCI` - Add an immediate value with carry.
- `SBC` - Subtract with carry.
- `SBCI` - Subtract an immediate value with carry.
- `MUL` - Unsigned multiplication.
- `MULS` - Signed multiplication.

#### Logical Operations

- `AND` - AND operation on two registers.
- `ANDI` - AND operation with an immediate value.
- `OR` - OR operation on two registers.
- `ORI` - OR operation with an immediate value.
- `XOR` - XOR operation on two registers.
- `XORI` - XOR operation with an immediate value.

#### Jump and Control Operations

- `BSET` - Set a bit in the status register.
- `BCLR` - Clear a bit in the status register.
- `CP` - Compare values in registers.
- `CPI` - Compare a register value with an immediate value.
- `BRBS` - Conditional jump if a bit in the status register is set.
- `BRBC` - Conditional jump if a bit in the status register is cleared.

## Simulation

To test the microprocessor, use the `testbench.vhd` file and run the simulation in ModelSim, Quartus, or another compatible tool.

## Future Improvements

- Implementation of a more advanced interrupt system.
- Expansion of the instruction set.
- Optimization of processor performance.

## Author

Project developed as part of the digital systems laboratory.
