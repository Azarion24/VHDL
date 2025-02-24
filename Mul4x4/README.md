# 4x4 Multiplier VHDL Module

This VHDL code implements a 4x4 multiplier using a series of full adders (FA) to perform partial product addition. The module takes two 4-bit inputs (`a` and `b`) and produces an 8-bit output (`y`) representing the product of the two inputs.

## Entity Ports
- **a**: 4-bit input vector (multiplicand).
- **b**: 4-bit input vector (multiplier).
- **y**: 8-bit output vector (product).

## Architecture Description

The architecture `Behavioral` uses a combination of AND gates and full adders (FA) to compute the product. The process involves generating partial products and summing them up in stages.

### Components
- **FA (Full Adder)**: A component that takes three inputs (`A`, `B`, and `CIN`) and produces a sum (`Y`) and a carry-out (`COUT`).

### Internal Signals
- **AB0, AB1, AB2, AB3**: 4-bit vectors storing the AND results of each bit of `a` with a specific bit of `b`.
- **CO1, CO2, CO3**: 4-bit vectors storing carry-out values from each full adder stage.
- **tmp1, tmp2, tmp3**: 4-bit vectors storing intermediate results from each addition stage.

### Logic
1. **Partial Product Generation**:
   - The AND operation is performed between each bit of `a` and each bit of `b`, resulting in four 4-bit vectors (`AB0`, `AB1`, `AB2`, `AB3`).

2. **Addition Stages**:
   - **First Level**: Adds `AB0` and `AB1` using four full adders, producing intermediate results `tmp1` and carry-outs `CO1`.
   - **Second Level**: Adds `tmp1` and `AB2` using four full adders, producing intermediate results `tmp2` and carry-outs `CO2`.
   - **Third Level**: Adds `tmp2` and `AB3` using four full adders, producing intermediate results `tmp3` and carry-outs `CO3`.

3. **Output Assignment**:
   - The final product `y` is constructed by combining the least significant bits from `AB0`, `tmp1`, `tmp2`, and `tmp3`, along with the carry-out from the last stage.

## Summary
This module multiplies two 4-bit numbers using a series of AND gates and full adders to compute partial products and sum them up in stages. The final 8-bit product is available at the output `y`.s