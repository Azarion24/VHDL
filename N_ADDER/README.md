# N-bit Adder VHDL Module

This VHDL code implements an N-bit adder using a series of 1-bit full adders (`SUM1B`). The module is generic, allowing the user to specify the number of bits (`N`) for the adder. It takes two N-bit inputs (`A` and `B`), a carry-in (`CIN`), and produces an N-bit sum (`Y`) and a carry-out (`COUT`).

## Entity Ports
- **A**: N-bit input vector (first operand).
- **B**: N-bit input vector (second operand).
- **CIN**: Carry-in input.
- **COUT**: Carry-out output.
- **Y**: N-bit output vector (sum of `A` and `B`).

## Generic Parameter
- **N**: Specifies the number of bits for the adder (default is 8).

## Architecture Description

The architecture `Behavioral` uses a generate statement to instantiate `N` instances of a 1-bit full adder (`SUM1B`). The adders are connected in a ripple-carry fashion, where the carry-out of one adder is connected to the carry-in of the next.

### Components
- **SUM1B (1-bit Full Adder)**: A component that takes three inputs (`A`, `B`, and `CIN`) and produces a sum (`Y`) and a carry-out (`COUT`).

### Internal Signals
- **tmp**: An N-bit vector used to propagate carry signals between the full adders.

### Logic
1. **Generate Statement**:
   - The generate statement creates `N` instances of the 1-bit full adder (`SUM1B`):
     - **First Adder (i = 0)**: Takes `CIN` as its carry-in and connects its carry-out to `tmp(1)`.
     - **Middle Adders (0 < i < N-1)**: Each adder takes the carry-out from the previous adder (`tmp(i)`) as its carry-in and connects its carry-out to `tmp(i+1)`.
     - **Last Adder (i = N-1)**: Takes the carry-out from the previous adder (`tmp(N-1)`) as its carry-in and connects its carry-out to `COUT`.

2. **Output Assignment**:
   - The sum bits (`Y`) are directly assigned from the outputs of the 1-bit adders.
   - The final carry-out (`COUT`) is assigned from the carry-out of the last adder.

## Summary
This module implements an N-bit ripple-carry adder using a series of 1-bit full adders. It is flexible, allowing the user to specify the number of bits (`N`) for the adder. The carry propagates through the adders, and the final sum and carry-out are produced at the outputs.